"""Type Database Models."""

from flask_admin.contrib.sqla import ModelView
from flask_login import current_user

from app import db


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
    ref_prefix = db.Column(db.String(12), nullable=True)

    __table_args__ = (db.PrimaryKeyConstraint("id_type"),)

    def __str__(self):
        return self.name


class TypeLOV(db.Model):
    """Define Type LOV (List Of Values) model to get specification from
    the SQL view Type_lov as defined in 'type_lov.sql' script."""

    __tablename__ = "Type_lov"

    id_type = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(20))
    subtype_of = db.Column(db.Integer)
    specification = db.Column(db.String, name="specification")
    prefix = db.Column(db.String(12), nullable=True)

    def __str__(self):
        return self.specification


class TypeView(db.Model):
    """Define TypeView model to get specification from the sql view TypeView."""

    __tablename__ = "Type_view"

    id_type = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(20))
    subtype_of = db.Column(db.Integer)
    specification = db.Column(db.String, name="specification")

    def __str__(self):
        return self.specification


# TODO: is this view used somewhere?
class TypeModelView(ModelView):
    """Customized Type View in order to allow delete places"""

    can_delete = True  # enable model deletion
    column_display_pk = True  # enable primary key displaying
    column_hide_backrefs = True

    can_export = True  # enable model exporting
    column_searchable_list = ["name"]

    def is_accessible(self):
        return (
            current_user.is_active
            and current_user.is_authenticated
            and current_user.has_role("superadmin")
            or current_user.has_role("admin")
        )


class TypeLOVView(ModelView):
    """Customized TypeView View in order to allow delete places"""

    can_edit = False
    can_delete = False
    column_display_pk = False
    can_create = False
    can_export = False
    column_searchable_list = ["specification"]
    column_exclude_list = ["name", "subtype_of"]
    column_labels = {
        "specification": "Spécification",
    }

    def is_accessible(self):

        if current_user.has_role("superadmin"):
            self.can_export = True
            self.can_create = True
            self.can_delete = True
            self.can_edit = True
        else:
            self.can_export = False
            self.can_create = True
            self.can_delete = False
            self.can_edit = False
        return (
            current_user.is_active
            and current_user.is_authenticated
            and current_user.has_role("superadmin")
            or current_user.has_role("admin")
        )
