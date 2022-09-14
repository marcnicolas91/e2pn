# -*- coding: utf-8 -*-
"""Material Database Model."""

from datetime import datetime
from time import time

from wtforms import validators

import jwt
from flask import current_app, flash, redirect, url_for
from flask_admin import AdminIndexView
from flask_admin.contrib.sqla import ModelView
from flask_admin.contrib.sqla.filters import BaseSQLAFilter
from flask_login import UserMixin, current_user
from werkzeug.security import generate_password_hash, check_password_hash
from flask_security import Security, SQLAlchemyUserDatastore
from app import db, login
from app.search import add_to_index, remove_from_index, query_index


class SearchableMixin:
    """Act as a "glue" layer between the SQLAlchemy and Elasticsearch worlds.

    All functions are class methods. Once attached to a model 'X' for example,
    the search() method above would be invoked as X.search(), without having
    to have an actual instance of class X.
    When attached to a model, this will give it the ability to automatically
    manage a full-text index associated with a SQLAlchemy model.
    """

    @classmethod
    def search(cls, expression: str, page: int, per_page: int):
        """Search a model expression in Elasticsearch database.

        Wraps the 'query_index()' function from app/search.py to replace
        the list of object IDs with actual objects.

        Returns the query that replaces the list of IDs, and also passes through
        the total number of search results as a second return value.
        """
        ids, total = query_index(cls.__tablename__, expression, page, per_page)
        if total == 0:
            return cls.query.filter_by(id=0), 0
        when = []
        for i, _ in enumerate(ids):
            when.append((ids[i], i))
        return cls.query.filter(cls.id.in_(ids)).order_by(
            db.case(when, value=cls.id)), total

    @classmethod
    def before_commit(cls, session):
        """Respond to events from SQLAlchemy, triggered before a commit takes place.

        The before handler is useful because the session hasn’t been committed yet,
        so we can look at it and figure out what objects are going to be added,
        modified and deleted, available as
        - session.new,
        - session.dirty and
        - session.deleted
        respectively.
        These objects are not going to be available anymore after the session is committed,
        so we need to save them before the commit takes place.
        We're using a session._changes dictionary to write these objects in a place that
        is going to survive the session commit, because as soon as the session is committed
        we will be using them to update the Elasticsearch index.
        """
        # pylint: disable=protected-access
        session._changes = {
            'add': list(session.new),
            'update': list(session.dirty),
            'delete': list(session.deleted)
        }

    @classmethod
    def after_commit(cls, session):
        """Respond to events from SQLAlchemy, triggered after a commit takes place.

        When the after_commit() handler is invoked, the session has been successfully committed,
        so this is the proper time to make changes on the Elasticsearch side. The session object
        has the _changes variable added in before_commit(), so now we can iterate over the added,
        modified and deleted objects and make the corresponding calls to the indexing functions
        in app/search.py.
        Once done we reset the _changes variable.
        """
        # pylint: disable=protected-access
        for obj in session._changes['add']:
            if isinstance(obj, SearchableMixin):
                add_to_index(obj.__tablename__, obj)
        for obj in session._changes['update']:
            if isinstance(obj, SearchableMixin):
                add_to_index(obj.__tablename__, obj)
        for obj in session._changes['delete']:
            if isinstance(obj, SearchableMixin):
                remove_from_index(obj.__tablename__, obj)
        session._changes = None

    @classmethod
    def reindex(cls):
        """Initialize the index from all the objects currently in the database.

        When the after_commit() handler is invoked, the session has been successfully committed,
        so this is the proper time to make changes on the Elasticsearch side.
        The session object has the _changes variable that I added in before_commit(), so now
        we can iterate over the added, modified and deleted objects and make the corresponding
        calls to the indexing functions in app/search.py.
        """
        for obj in cls.query:
            add_to_index(cls.__tablename__, obj)


# pylint: disable=no-member
db.event.listen(db.session, 'before_commit', SearchableMixin.before_commit)
db.event.listen(db.session, 'after_commit', SearchableMixin.after_commit)


roles_users_table = db.Table('roles_users',
                             db.Column('users_id', db.Integer(),
                                       db.ForeignKey('users.id')),
                             db.Column('roles_id', db.Integer(),
                                       db.ForeignKey('roles.id'))
                             )


# Define models for the users and user roles
class Roles(db.Model):
    id = db.Column(db.Integer(), primary_key=True)
    name = db.Column(db.String(80), unique=True)
    description = db.Column(db.String(255))


class User(UserMixin, db.Model):
    """Define a User with its password management.

    The mixin class 'UserMixin' is provided by Flask-Login; it gives some
    generic implementations that are appropriate for most user model classes.
    """

    __tablename__: str = "User"

    id = db.Column(db.Integer, primary_key=True)
    username = db.Column(db.String(64), index=True, unique=True)
    email = db.Column(db.String(120), index=True, unique=True)
    password_hash = db.Column(db.String(128))

    def __repr__(self):  # noqa: D105
        return f"<User {self.username}>"

    def set_password(self, password):
        """Generate a password hash with a Werkzeug utility."""
        self.password_hash = generate_password_hash(password)

    def check_password(self, password):
        """Check a password against its hash value using a Werkzeug utility."""
        return check_password_hash(self.password_hash, password)

    def get_reset_password_token(self, expires_in=600):
        """Generate a JWT token as a string.

        The decode(’utf-8’) is necessary because the jwt.encode() function returns
        the token as a byte sequence, but in the application it is more convenient
        to have the token as a string.
        """
        return jwt.encode(
            {'reset_password': self.id, 'exp': time() + expires_in},
            current_app.config['SECRET_KEY'],
            algorithm='HS256'
        ).decode('utf-8')

    # pylint: disable=inconsistent-return-statements
    @staticmethod
    def verify_reset_password_token(token):
        """Take a token and attempt to decode it by invoking PyJWT’s jwt.decode() function.

        If the token cannot be validated or is expired, an exception will be raised,
        and in that case we catch it to prevent the error, and then return None to the caller.
        If the token is valid, then the value of the reset_password key from the token’s payload
        is the ID of the user, so we can load the user and return it.
        """
        # pylint: disable=broad-except
        try:
            user_id = jwt.decode(
                token,
                current_app.config['SECRET_KEY'],
                algorithms=['HS256']
            )['reset_password']
        except jwt.ExpiredSignatureError:
            flash("Signature expired. Please log in again.")
            return
        except jwt.InvalidTokenError:
            flash("Invalid token. Please log in again.")
            return
        except Exception as _:  # noqa: F841
            return
        return User.query.get(user_id)

    def __str__(self):
        return self.username


@login.user_loader
def load_user(user_id):
    """Get a user from database.

    The user loader is registered with Flask-Login with the @login.user_loader decorator.
    The id that Flask-Login passes to the function as an argument is going to be a string,
    so databases that use numeric IDs need to convert the string to integer.
    """
    return User.query.get(int(user_id))


class Place(SearchableMixin, db.Model):
    """Define a Place with some searchable attributs."""

    __tablename__ = "Place"
    __searchable__ = ['room']

    id = db.Column(db.Integer, primary_key=True)
    building = db.Column(db.String(10), nullable=False, default='Bat.100')
    room = db.Column(db.String(25), nullable=False, default='réserve')

    # materials = db.relationship('Stored', back_populates='place')

    def __repr__(self):  # noqa: D105
        return f"<Place {self.id} - {self.building  } - {self.room}>"

    def __str__(self):
        return self.building + " - " + self.room


class Stored(db.Model):
    """Associate a Material with a Place.

    A Material can be used in many Places, and a Place can store many Materials.
    'Stored.id_material' is the foreign key of the relationship between Material
    and Stored.
    'Stored.id_place' is the foreign key of the relationship between Place
    and Stored.
    """

    __tablename__ = "Stored"

    id_material = db.Column(
        db.Integer,
        # db.ForeignKey(
        #     'Material.id', ondelete='SET NULL', onupdate='CASCADE'
        # )
    )
    id_place = db.Column(
        db.Integer,
        # db.ForeignKey(
        #     'Place.id', ondelete='SET NULL', onupdate='CASCADE'
        # )
    )
    booked_on = db.Column(db.DateTime)
    who = db.Column(db.String(25))
    why = db.Column(db.String(30))

    db.ForeignKeyConstraint(['id_material'], ['material.id'], name='fk_Stored_Material')
    db.ForeignKeyConstraint(['id_place'], ['place.id'], name='fk_Stored_Place')

    # place = db.relationship("Place", back_populates="materials")
    # material = db.relationship("Material", back_populates="places")

    __table_args__ = (
        db.PrimaryKeyConstraint('id_place', 'id_material', 'booked_on'),
        {},
    )

    def __repr__(self):  # noqa: D105
        return f"<Stored {self.id_material}-{self.id_place}>"


# pylint: disable=too-few-public-methods
class Comment(db.Model):
    """Define a Comment.

    A Material has many Comments, and a Comment has one Material.
    'Comment.id_material' is the foreign key of the relationship between Material
    and Comment.
    """

    __tablename__ = "Comment"

    id = db.Column(db.Integer, primary_key=True)
    id_material = db.Column(
        db.Integer,
        db.ForeignKey(
            'Material.id', ondelete='CASCADE', onupdate='CASCADE'
        )
    )

    comment_txt = db.Column(db.Text, nullable=False)
    ens_name = db.Column(db.String(25))
    ens_mail = db.Column(db.String(45))
    status = db.Column(db.String(15), nullable=False, default='')
    added_on = db.Column(db.DateTime, nullable=False, default='2022-01-01')

    # material = db.relationship('Material', back_populates='comments')

    __table_args__ = (
        db.CheckConstraint("status IN ('', 'validé', 'archivé')"),
    )

    def __repr__(self):  # noqa: D105
        return f"<Comment {self.id}-{self.status}>"

    def __str__(self):
        return self.id


# pylint: disable=too-few-public-methods
class Repair(db.Model):
    """Define a Repair.

    A Material has many Repairs, and a Repair is for one Material.
    'Repair.id_material' is the foreign key of the relationship between Material
    and Repair.
    """

    __tablename__ = "Repair"

    id = db.Column(db.Integer, primary_key=True)
    id_material = db.Column(
        db.Integer,
        db.ForeignKey(
            'Material.id', ondelete='CASCADE', onupdate='CASCADE'
        )
    )
    added = db.Column(db.DateTime, nullable=False, default='2022-01-01')
    repaired = db.Column(db.DateTime, nullable=True)
    status = db.Column(db.String(15), nullable=False, default='')

    # material = db.relationship('Material', back_populates='repairs')

    __table_args__ = (
        db.CheckConstraint("status IN ('', 'en panne', 'en réparation', 'réparé')"),
        db.CheckConstraint("added < repaired"),
    )

    def __repr__(self):  # noqa: D105
        return f"<Repair {self.id}-{self.status}>"


# pylint: disable=too-few-public-methods
class Brand(db.Model):
    """Define a Brand.

    Each Material is sold by a Brand and a Brand builds many Materials.
    'Material.id_brand' is the foreign key of the relationship between Material
    and Brand.
    """

    __tablename__ = "Brand"
    __searchable__ = ['name']

    id_brand = db.Column(db.Integer,  primary_key=True)
    name = db.Column(db.String(20), nullable=False, default='')

#    def __repr__(self):  # noqa: D105
#        return f"<Brand {self.id_brand}-{self.name}>"

    def __str__(self):
        return self.name


# pylint: disable=too-few-public-methods
class Type(db.Model):
    """Define a material Type.

    Each Material is characterised by a Type and a Type specify many Materials.
    'Material.id_type' is the foreign key of the relationship between Material
    and Type.
    """

    __tablename__ = "Type"

    id_type = db.Column(db.Integer)
    name = db.Column(db.String(20), nullable=False, default='')
    subtype_of = db.Column(db.Integer)

    # materials = db.relationship('Material', back_populates='type')

    __table_args__ = (
        db.PrimaryKeyConstraint('id_type'),
    )

    def __str__(self):
        return self.name


class Material(SearchableMixin, db.Model):
    """Define a Material with some searchable attributs.

    - Many to One relations:
      + Material <- 1..* ----- 1 -> Brand
      + Material <- 1..* ----- 1 -> Type
    - One to Many relations:
      + Material <- 1 ------1..* -> Repair
      + Material <- 1 ------1..* -> Comment
    - Many to Many relations (Association Object):
      + Material <- 1 --- 1..* - Stored - 1..* --- 1 -> Place
    """

    __tablename__ = "Material"
    __searchable__ = ['reference', 'status', 'type']

    id = db.Column(db.Integer, primary_key=True)
    reference = db.Column(db.String(15), nullable=False)
    type = db.Column(
        db.Integer,
        db.ForeignKey(Type.id_type),
        nullable=False,
        default=1
    )
    types = db.relationship(Type)

    status = db.Column(db.String(45), nullable=False)

    id_brand = db.Column(
        db.Integer,
        db.ForeignKey(Brand.id_brand),
        nullable=False,
        default='')
    brand = db.relationship(Brand)

    comment = db.Column(db.String(100), nullable=True)
    serial_id = db.Column(db.String(35), nullable=True)

    id_place = db.Column(
        db.Integer,
        db.ForeignKey(Place.id),
        nullable=False,
        default='')
    places = db.relationship(Place)

    added_on = db.Column(db.DateTime, nullable=False, default=datetime.now)

    # repairs = db.relationship('Repair', back_populates='material')
    # comments = db.relationship('Comment', back_populates='material')

    def __str__(self):
        return self.reference


class FilterStatusNotDefaillant(BaseSQLAFilter):
    def apply(self, query, value, alias=None):
        if value != '0':
            return query.filter(self.column == "défaillant")
        else:
            return query.filter(self.column != "défaillant")

    def operation(self):
        return 'défaillant ?'


class MaterialsAdminIndexView(AdminIndexView):
    """Customized admin index view for Materials application

    Default administrative interface index page when visiting the /admin/ URL.
    """

    # Flask-Login integration
    # TODO migrate to Flask-Security?
    #  (https://flask-admin.readthedocs.io/en/v1.6.0/introduction/#using-flask-security)
    def is_accessible(self):
        return current_user.is_authenticated

    def inaccessible_callback(self, name, **kwargs):
        return redirect(url_for('main.index'))


class MaterialModelView(ModelView):

    column_display_pk = False
    column_sortable_list = ['reference',  ('brand', 'brand.name'), ('types', 'types.name'), ('places', 'places.room'),
                            'status',  'added_on', 'serial_id', 'comment']
    column_list = ['reference', 'brand', 'types', 'status', 'serial_id', 'comment', 'places', 'added_on']

    column_hide_backrefs = False

    form_args = {
        'reference': {
            'label': 'Reference',
            'validators': [validators.DataRequired()]
        }
    }

    form_ajax_refs = {
        'brand': {
            'fields': (Brand.name,)
        }
    }
    can_export = True
    column_searchable_list = ['reference', 'status', 'comment', 'serial_id']
    column_filters = (FilterStatusNotDefaillant(
                    Material.status, "status défailllant", options=(('1', 'Oui'), ('0', 'Non'))),
                    'reference',
                    'serial_id',
                    'types.name',
                    'places',)


class PlaceModelView(ModelView):
    """Customized Place View in order to allow delete places"""
    can_delete = True  # enable model deletion
    column_display_pk = False
    column_hide_backrefs = True

    can_export = True
    column_searchable_list = ['room']


class BrandModelView(ModelView):
    page_size = 10
    column_display_pk = False
    column_hide_backrefs = True

    can_export = True
    column_searchable_list = ['name']


class TypeModelView(ModelView):
    can_delete = True  # enable model deletion
    column_display_pk = True
    column_hide_backrefs = True

    can_export = True
    column_searchable_list = ['name']
