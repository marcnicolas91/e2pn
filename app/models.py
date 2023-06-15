# -*- coding: utf-8 -*-
"""Material Database Model."""

from datetime import datetime
import os
import pyqrcode

from config import Config
from flask_security.models import fsqla

from app import db

basedir = os.path.abspath(os.path.dirname(__file__))
assets_filepath = os.path.join(basedir, "assets/")

status_Enum = db.Enum(
    "fonctionnel", "inconnu", "défectueux", "défaillant", name="status"
)
status_Comment_Enum = db.Enum("en attente", "validé", "archivé")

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
class RoleModel(fsqla.FsRoleMixin, db.Model):
    __tablename__ = "role"
    id = db.Column(db.Integer(), primary_key=True)
    name = db.Column(db.String(80), unique=True)
    description = db.Column(db.String(255))
    permissions = db.Column(db.UnicodeText)

    def __str__(self):
        return self.name


class UserModel(fsqla.FsUserMixin, db.Model):
    """Define a User with its password management.

    The mixin class 'FsUserMixin' is provided by Flask-Security-Too; it gives
    some generic implementations that are appropriate for our user model class.
    """

    __tablename__: str = "user"

    roles = db.relationship(
        "RoleModel", secondary="roles_users", backref=db.backref("user", lazy="dynamic")
    )

    def __repr__(self):  # noqa: D105
        return f"<User {self.username}>"

    def __str__(self):
        return self.username


class RolesUsers(db.Model):
    __tablename__ = "roles_users"
    id = db.Column(db.Integer(), primary_key=True)
    user_id = db.Column("user_id", db.Integer(), db.ForeignKey("user.id"))
    role_id = db.Column("role_id", db.Integer(), db.ForeignKey("role.id"))


class Owner(db.Model):
    """Define a Owner."""

    __tablename__ = "Owner"
    id_owner = db.Column(db.Integer(), primary_key=True)
    name = db.Column(db.String(15))

    def __str__(self):
        return self.name


class Place(db.Model):
    """Define a Place."""

    __tablename__ = "Place"

    id = db.Column(db.Integer, primary_key=True)
    building = db.Column(db.String(10), nullable=False, default="Bat.100")
    room = db.Column(db.String(25), nullable=False, default="réserve")

    def __repr__(self):  # noqa: D105
        return f"<Place {self.id} - {self.building} - {self.room}>"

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

    db.ForeignKeyConstraint(["id_material"], ["material.id"], name="fk_Stored_Material")
    db.ForeignKeyConstraint(["id_place"], ["place.id"], name="fk_Stored_Place")

    __table_args__ = (
        db.PrimaryKeyConstraint("id_place", "id_material", "booked_on"),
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
        db.Integer, db.ForeignKey("Material.id", ondelete="CASCADE", onupdate="CASCADE")
    )

    comment_txt = db.Column(db.Text, nullable=False)
    ens_name = db.Column(db.String(25))
    ens_mail = db.Column(db.String(45))
    status = db.Column(status_Comment_Enum)
    added_on = db.Column(db.DateTime, nullable=False, default="")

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
        db.Integer, db.ForeignKey("Material.id", ondelete="CASCADE", onupdate="CASCADE")
    )
    added = db.Column(db.DateTime, nullable=False, default="2022-01-01")
    repaired = db.Column(db.DateTime, nullable=True)
    status = db.Column(db.String(15), nullable=False, default="")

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
    name = db.Column(db.String(20), nullable=False, default="")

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
    name = db.Column(db.String(20), nullable=False, default="")
    subtype_of = db.Column(db.Integer)

    __table_args__ = (db.PrimaryKeyConstraint("id_type"),)

    def __str__(self):
        return self.name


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
        db.Integer, db.ForeignKey(TypeLOV.id_type), nullable=False, default=1
    )
    types = db.relationship(TypeLOV)
    model = db.Column(db.String(15))
    status = db.Column(status_Enum)

    id_brand = db.Column(
        db.Integer, db.ForeignKey(Brand.id_brand), nullable=False, default=""
    )
    brand = db.relationship(Brand)

    serial_id = db.Column(db.String(35), nullable=True)

    id_place = db.Column(
        db.Integer, db.ForeignKey(Place.id), nullable=True, default="1"
    )
    places = db.relationship(Place)

    id_owner = db.Column(
        db.Integer,
        db.ForeignKey(Owner.id_owner),
    )
    owner = db.relationship(Owner)

    inventory_date = db.Column(db.String(15))
    added_on = db.Column(db.DateTime, nullable=False, default=datetime.now)

    qrcode_path = db.Column(db.String(250), unique=True)

    comments = db.relationship(Comment, backref="material")
    comment = db.Column(db.String(100), nullable=True)

    def __str__(self):
        return self.reference
