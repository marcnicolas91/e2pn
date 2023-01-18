# -*- coding: utf-8 -*-
"""Material Database Model."""

from datetime import datetime
from time import time

from wtforms import validators
import os

from config import Config
import jwt
from flask import current_app, flash, redirect, url_for, request, send_file
from flask_admin import AdminIndexView, expose, BaseView
from flask_admin.contrib.sqla import ModelView
from flask_admin.contrib.sqla.filters import BaseSQLAFilter
from flask_login import current_user
from flask_security import UserMixin, RoleMixin
from jinja2.utils import markupsafe
from werkzeug.security import check_password_hash

from app import db, login
import pyqrcode
from reportlab.pdfgen import canvas
from reportlab.lib.pagesizes import A4

basedir = os.path.abspath(os.path.dirname(__file__))
assets_filepath = os.path.join(basedir, 'assets/')

status_Enum = db.Enum('fonctionnel', 'inconnu', 'défectueux', 'défaillant', name='status')
status_Comment_Enum = db.Enum('en attente', 'validé', 'archivé')

# TODO: À définir dans `config/Config()` en récupérant le contexte de l'application
# cf #70 (https://gitlab.in2p3.fr/Web-IJCLab/e2pn/-/issues/70)
ITEMS_PER_PAGE = 1000


def create_one_qrcode(_id):
    """
    Crée le QRCode d'un Material pointant vers sa page d'édition.

    Parameters
    ----------
    _id : str
        Id du Material dont on veut créer le QRCode.

    Returns
    -------
    str
        le nom du fichier du QRCode ('qrcode/material_id_N.png').
    """

    filename_thumb = f"qrcode/material_id_{_id}_thumb.png"
    filename = f"qrcode/material_id_{_id}.png"
    filepath_thumb = assets_filepath + filename_thumb
    filepath = assets_filepath + filename
    url_qrcode = Config.URL_SERVER + "material/details/?id=" + _id

    qrcode = pyqrcode.create(url_qrcode)
    qrcode.png(filepath, scale=1)
    qrcode.png(filepath_thumb, scale=1)
    return filename


# Define models for the users and user roles
class Role(RoleMixin, db.Model):
    __tablename__ = "Role"
    id = db.Column(db.Integer(), primary_key=True)
    name = db.Column(db.String(80), unique=True)
    description = db.Column(db.String(255))

    def __str__(self):
        return self.name


class User(UserMixin, db.Model):
    """Define a User with its password management.

    The mixin class 'UserMixin' is provided by Flask-Login; it gives some
    generic implementations that are appropriate for most user model classes.
    """

    __tablename__: str = "User"

    id = db.Column(db.Integer, primary_key=True)
    username = db.Column(db.String(64), index=True, unique=True)
    email = db.Column(db.String(120), index=True, unique=True)
    password = db.Column(db.String(255))
    active = db.Column(db.Boolean())
    last_login = db.Column(db.DateTime)
    previous_login = db.Column(db.DateTime)

    roles = db.relationship(
        'Role',
        secondary='roles_users',
        backref=db.backref('users', lazy='dynamic')
    )

    def __repr__(self):  # noqa: D105
        return f"<User {self.username}>"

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


class RolesUsers(db.Model):
    __tablename__ = 'roles_users'
    id = db.Column(db.Integer(), primary_key=True)
    user_id = db.Column('user_id', db.Integer(), db.ForeignKey(User.id))
    role_id = db.Column('role_id', db.Integer(), db.ForeignKey(Role.id))


class Owner(db.Model):
    """Define a Owner."""
    __tablename__ = 'Owner'
    id_owner = db.Column(db.Integer(), primary_key=True)
    name = db.Column(db.String(15))

    def __str__(self):
        return self.name


class Place(db.Model):
    """Define a Place."""

    __tablename__ = "Place"

    id = db.Column(db.Integer, primary_key=True)
    building = db.Column(db.String(10), nullable=False, default='Bat.100')
    room = db.Column(db.String(25), nullable=False, default='réserve')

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

    id_material = db.Column(db.Integer)
    id_place = db.Column(db.Integer)
    booked_on = db.Column(db.DateTime)
    who = db.Column(db.String(25))
    why = db.Column(db.String(30))

    db.ForeignKeyConstraint(['id_material'], ['material.id'], name='fk_Stored_Material')
    db.ForeignKeyConstraint(['id_place'], ['place.id'], name='fk_Stored_Place')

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
    status = db.Column(status_Comment_Enum)
    added_on = db.Column(db.DateTime, nullable=False, default='')

    __table_args__ = (
        db.CheckConstraint("status IN ('en attente', 'validé', 'archivé')"),
    )

    def __repr__(self):  # noqa: D105
        return f"<Comment {self.id}-{self.status}>"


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

    id_brand = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(20), nullable=False, default='')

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

    id_type = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(20), nullable=False, default='')
    subtype_of = db.Column(db.Integer)

    __table_args__ = (
        db.PrimaryKeyConstraint('id_type'),
    )

    def __str__(self):
        return self.name


class TypeView(db.Model):
    """Define TypeView model to get specification from the sql view TypeView."""
    __tablename__ = "Type_view"

    id_type = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(20))
    subtype_of = db.Column(db.Integer)
    specification = db.Column(db.String, name="specification")

    def __str__(self):
        return self.specification


class TypeLOV(db.Model):
    """Define Type LOV (List Of Values) model to get specification from
    the SQL view Type_lov."""
    __tablename__ = "Type_lov"

    id_type = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(20))
    subtype_of = db.Column(db.Integer)
    specification = db.Column(db.String, name="specification")

    def __str__(self):
        return self.specification


class Material(db.Model):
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

    id = db.Column(db.Integer, primary_key=True)
    reference = db.Column(db.String(15), nullable=False)
    type = db.Column(
        db.Integer,
        db.ForeignKey(TypeLOV.id_type),
        nullable=False,
        default=1
    )
    types = db.relationship(TypeLOV)
    model = db.Column(db.String(15))
    status = db.Column(status_Enum)

    id_brand = db.Column(
        db.Integer,
        db.ForeignKey(Brand.id_brand),
        nullable=False,
        default='')
    brand = db.relationship(Brand)

    serial_id = db.Column(db.String(35), nullable=True)

    id_place = db.Column(
        db.Integer,
        db.ForeignKey(Place.id),
        nullable=True,
        default='1')
    places = db.relationship(Place)

    id_owner = db.Column(
        db.Integer,
        db.ForeignKey(Owner.id_owner),
    )
    owner = db.relationship(Owner)

    inventory_date = db.Column(db.String(15))
    added_on = db.Column(db.DateTime, nullable=False, default=datetime.now)

    qrcode_path = db.Column(db.String(250), unique=True)

    comments = db.relationship(Comment, backref='material')

    comment = db.Column(db.String(100), nullable=True)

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
    can_view_details = True
    details_template = "admin/material_details.html"
    column_list = [
        'reference',
        'brand',
        'types',
        'model',
        'status',
        'places',
        'owner',
        'inventory_date',
        'serial_id',
        'comments',
        'qrcode_path'
    ]
    column_sortable_list = [
        'reference',
        ('brand', 'brand.name'),
        ('types', 'types.specification'),
        'model',
        'status',
        ('places', 'places.room'),
        ('owner', 'owner.name'),
        'inventory_date',
        'serial_id',
        ('comments', 'comments.comment_txt'),
    ]

    column_labels = {
        'qrcode_path': "QRCode"
    }

    column_hide_backrefs = False

    form_args = {
        'reference': {
            'label': 'Reference',
            'validators': [validators.DataRequired()]
        },

    }
    form_columns = ('reference', 'brand', 'types', 'model', 'status', 'places', 'owner',
                    'inventory_date', 'serial_id', 'comments', 'qrcode_path')
    form_excluded_columns = ('added_on',)

    form_ajax_refs = {
        'brand': {
            'fields': (Brand.name,)
        },
        'types': {
            'fields': (TypeLOV.specification,)
        },
        'places': {
            'fields': (Place.building,)
        },
        'owner': {
            'fields': (Owner.name,)
        },
        'comments':
        {
            'fields': (Comment.comment_txt,)
        }
    }

    column_details_list = form_columns
    column_searchable_list = ['reference', 'status', 'comment', 'serial_id']

    column_filters = (
        FilterStatusNotDefaillant(
            Material.status,
            "status défailllant",
            options=(('1', 'Oui'), ('0', 'Non'))
        ),
        'reference',
        'serial_id',
        'types.specification',
        'places',
        'status',
    )
    page_size = ITEMS_PER_PAGE
    can_set_page_size = True

    def _list_thumbnail(view, context, model, name):
        if not model.qrcode_path:
            return markupsafe.Markup('<p>&#8709;</p>')
        return markupsafe.Markup(
            '<a href="%s" target="_blank"><p>&#10004 </p<a>' %
            (url_for('static', filename=model.qrcode_path)))

    def _html_link_reference(self, context, model, name):
        material_url = f"{request.host_url}material/details/?id={model.id}"
        return markupsafe.Markup(f"<a href={material_url}>{model.reference}</a>")

    def _show_last_comment(self, context, model, name):
        if model.comments:
            return markupsafe.Markup(f"{model.comments[-1].comment_txt}")

    column_formatters = {
        'qrcode_path': _list_thumbnail,
        'reference': _html_link_reference,
        'comments': _show_last_comment,
    }

    def on_form_prefill(self, form, id):
        if not current_user.has_role('superadmin') and not current_user.has_role('admin'):
            form.reference.render_kw = {'disabled': "disabled"}
            form.brand.render_kw = {'disabled': "disabled"}
            form.types.render_kw = {'disabled': "disabled"}
            form.model.render_kw = {'disabled': "disabled"}
            form.places.render_kw = {'disabled': "disabled"}
            form.owner.render_kw = {'disabled': "disabled"}
            form.inventory_date.render_kw = {'disabled': "disabled"}
            form.serial_id.render_kw = {'disabled': "disabled"}
            form.qrcode_path.render_kw = {'disabled': "disabled"}

    def _handle_view(self, name, *args, **kwargs):
        if not current_user.is_authenticated:
            return redirect(url_for('security.login', next=request.url))

        if current_user.has_role('superadmin'):
            self.can_export = True
            self.can_create = True
            self.can_delete = True
            self.can_edit = True
        else:
            self.can_export = False
            self.can_create = False
            self.can_delete = False
            self.can_edit = True

    from flask_admin.actions import action

    @action('export_qrcode', 'Export QR Code')
    def action_export_qrcode(self, ids):

        NB_QRCODES_PER_PAGE = 28
        NB_QRCODE_PER_LINE = 4

        file_n = assets_filepath + "qrcode.pdf"
        c1 = canvas.Canvas(file_n, pagesize=A4)
        y_inter = 115
        y_dep = 85
        x_dep = 50

        xs = [
            x_dep,
            x_dep + ((A4[0] / 4) - 20),
            x_dep + 2 * ((A4[0] / 4) - 20),
            x_dep + 3 * ((A4[0] / 4) - 20)
        ]
        ys = [
            A4[1] - y_dep,  # A4[1] - 120,
            A4[1] - (y_dep + y_inter),  # A4[1] - 235,
            A4[1] - (y_dep + 2 * y_inter),  # A4[1] - 345,
            A4[1] - (y_dep + 3 * y_inter),  # A4[1] - 455,
            A4[1] - (y_dep + 4 * y_inter),  # A4[1] - 565,
            A4[1] - (y_dep + 5 * y_inter),  # A4[1] - 675,
            A4[1] - (y_dep + 6 * y_inter),  # A4[1] - 785
        ]
        nb_pages = int(len(ids) / 28) + 1
        tab_ids = []
        for i in range(nb_pages):
            tab_ids.append([])
            for j in range(NB_QRCODES_PER_PAGE):
                tab_ids[i].append(0)

        nb_qrcode_page = 0
        nbpage = 0
        for _id in ids:
            if nb_qrcode_page > NB_QRCODES_PER_PAGE - 1:
                nbpage += 1
                nb_qrcode_page = 0
            tab_ids[nbpage][nb_qrcode_page] = _id
            nb_qrcode_page += 1

        for page in range(nb_pages):
            for qrcode in range(NB_QRCODES_PER_PAGE):
                if tab_ids[page][qrcode] == 0:
                    break
                num_line = qrcode % NB_QRCODE_PER_LINE
                num_col = int(qrcode / NB_QRCODE_PER_LINE)
                _material = Material.query.get(tab_ids[page][qrcode])
                x = xs[num_line]
                y = ys[num_col]
                c1.drawString(x + 5, y - 9, _material.reference)
                filename = os.path.abspath(
                    current_app.root_path + "/assets/" + _material.qrcode_path
                )
                c1.drawImage(filename, x, y)

            c1.showPage()
        c1.save()
        qrcodes_filename = "qrcodes_from_" + str(ids[0]) + "_to_" + str(ids[-1]) + ".pdf"
        return send_file(file_n, as_attachment=True, download_name=qrcodes_filename)

    @action('moving', 'Moving material', 'Are you sure you want to move selected material(s)?')
    def action_move(self, ids):
        _places = db.session.query(Place).all()
        return self.render('admin/move_material.html', places=_places, ids=ids)

    @action('generate_qrcode', 'Generate Qrcode')
    def action_generate_qrcode(self, ids):
        # En attendant de pouvoir afficher tous les Material sur la meme page
        # on génère tous les QRCodes quelque soit la sélection cochée
        ids = db.session.query(Material.id).all()
        for _id in ids:
            id_number = str(_id[0])
            filename_qrcode = create_one_qrcode(id_number)
            _material = Material.query.filter_by(id=id_number).first()
            _material.qrcode_path = filename_qrcode
            db.session.commit()

    def after_model_change(self, form, model, is_created):
        if is_created:
            _id = db.session.query(Material.id).order_by(Material.id.desc()).first()
            id_number = str(_id[0])
            filename_qrcode = create_one_qrcode(id_number)
            _material = Material.query.filter_by(id=id_number).first()
            _material.qrcode_path = filename_qrcode
            db.session.commit()


class PlaceModelView(ModelView):
    """Customized Place View in order to allow delete places"""
    can_delete = True  # enable model deletion
    column_display_pk = False  # disable primary key displaying
    column_hide_backrefs = True

    can_export = True  # enable model exporting
    column_searchable_list = ['room']

    def is_accessible(self):
        return (current_user.is_active
                and current_user.is_authenticated
                and current_user.has_role('superadmin')
                or current_user.has_role('admin'))


class BrandModelView(ModelView):
    """Customized Brand View"""
    page_size = 10
    column_display_pk = False  # disable primary key displaying
    column_hide_backrefs = True

    can_export = True  # enable model exporting
    column_searchable_list = ['name']

    def is_accessible(self):
        return (current_user.is_active
                and current_user.is_authenticated
                and current_user.has_role('superadmin')
                or current_user.has_role('admin'))


class TypeModelView(ModelView):
    """Customized Type View in order to allow delete places"""
    can_delete = True  # enable model deletion
    column_display_pk = True  # enable primary key displaying
    column_hide_backrefs = True

    can_export = True  # enable model exporting
    column_searchable_list = ['name']

    def is_accessible(self):
        return (current_user.is_active
                and current_user.is_authenticated
                and current_user.has_role('superadmin')
                or current_user.has_role('admin'))


class OwnerModelView(ModelView):
    """Customized Owner View in order to allow delete places"""
    can_delete = True  # enable model deletion
    column_display_pk = False  # disable primary key displaying
    column_hide_backrefs = True

    can_export = True  # enable model exporting
    column_searchable_list = ['name']

    def is_accessible(self):
        return (current_user.is_active
                and current_user.is_authenticated
                and current_user.has_role('superadmin')
                or current_user.has_role('admin'))


class UserModelView(ModelView):
    """Customized User View"""

    column_list = ["username", "email", "roles"]

    def is_accessible(self):
        return (current_user.is_active
                and current_user.is_authenticated
                and current_user.has_role('superadmin')
                or current_user.has_role('admin'))

    def _handle_view(self, name, **kwargs):

        if current_user.has_role('superadmin'):
            self.can_export = True
            self.can_create = True
            self.can_delete = True
            self.can_edit = True
        else:
            self.can_export = False
            self.can_create = False
            self.can_delete = False
            self.can_edit = False


class TypeViewModelView(ModelView):
    """Customized TypeView View in order to allow delete places"""
    can_edit = False
    can_delete = False
    column_display_pk = False
    can_create = False
    can_export = False
    column_searchable_list = ['specification']
    column_exclude_list = ["name", "subtype_of"]

    def is_accessible(self):
        return (current_user.is_active
                and current_user.is_authenticated
                and current_user.has_role('superadmin')
                or current_user.has_role('admin'))


class CommentsModelView(ModelView):

    column_list = [
        'material',
        'comment_txt',
        'ens_name',
        'ens_mail',
        'status',
        'added_on'
    ]

    def _format_date_added_on(self, context, model, name):
        if model.added_on:
            return model.added_on.strftime("%d/%m/%Y %H:%M")

    def _html_link_material(self, context, model, name):
        material_url = f"{request.host_url}material/details/?id={model.id_material}"
        mater = Material.query.filter_by(id=model.id_material).first()
        return markupsafe.Markup(f"<a href={material_url}>{mater.reference}</a>")

    column_formatters = {
        'material': _html_link_material,
        'added_on': _format_date_added_on,
    }

    @expose("/new")
    def create_form(self):
        form = super(CommentsModelView, self).create_form()
        if request.args.get('id_material'):
            id_mat = request.args.get('id_material')
            mater = Material.query.filter_by(id=id_mat).first()
            form.material.data = mater
            form.material.render_kw = {'disabled': "disabled"}

        form.status.data = "en attente"
        form.status.render_kw = {'disabled': "disabled"}
        form.added_on.data = datetime.now()
        form.added_on.render_kw = {'disabled': "disabled"}

        return form

    def is_visible(self):
        return current_user.has_role("superadmin") or current_user.has_role("admin")

    def _handle_view(self, name, **kwargs):

        if current_user.has_role('superadmin'):
            self.can_export = True
            self.can_create = True
            self.can_delete = True
            self.can_edit = True
        else:
            self.can_export = False
            self.can_create = True
            self.can_delete = False
            self.can_edit = False


class GetComments(BaseView):
    def is_visible(self):
        return False

    @expose("/")
    def get_comments_from_ids(self):
        l_cid = request.args.getlist("comments_ids")
        _comments = Comment.query.filter(Comment.id.in_(l_cid))
        _all_materials = Material.query.all()
        return self.render('admin/comment.html', comments=_comments, materials=_all_materials)

    def is_accessible(self):
        return (current_user.is_active
                and current_user.is_authenticated
                and current_user.has_role('superadmin')
                or current_user.has_role('admin'))
