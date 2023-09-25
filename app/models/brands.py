"""Brand Database Model."""

from flask_admin.contrib.sqla import ModelView
from flask_login import current_user

from app import db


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


class BrandView(ModelView):
    """Customized Brand View"""

    page_size = 10
    column_display_pk = False  # disable primary key displaying
    column_hide_backrefs = True

    can_export = True  # enable model exporting
    column_searchable_list = ["name"]

    column_labels = {"name": "Marque"}

    def is_accessible(self):
        return (
            current_user.is_active
            and current_user.is_authenticated
            and current_user.has_role("superadmin")
            or current_user.has_role("admin")
        )
