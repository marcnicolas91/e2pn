"""Owner Database Model."""

from flask_admin.contrib.sqla import ModelView
from flask_login import current_user

from app import db


class Owner(db.Model):
    """Define a Owner."""

    __tablename__ = "Owner"
    id_owner = db.Column(db.Integer(), primary_key=True)
    name = db.Column(db.String(15))

    def __str__(self):
        return self.name


class OwnerView(ModelView):
    """Customized Owner View in order to allow delete items"""

    can_delete = True  # enable model deletion
    column_display_pk = False  # disable primary key displaying
    column_hide_backrefs = True

    can_export = True  # enable model exporting
    column_searchable_list = ["name"]
    column_labels = {"name": "Nom"}

    def is_accessible(self):
        return (
            current_user.is_active
            and current_user.is_authenticated
            and current_user.has_role("superadmin")
            or current_user.has_role("admin")
        )
