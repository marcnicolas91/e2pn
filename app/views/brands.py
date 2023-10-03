"""Brands view for E2PN."""

from flask_admin.contrib.sqla import ModelView
from flask_login import current_user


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
