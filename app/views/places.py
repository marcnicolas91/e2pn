"""Places view for E2PN."""

from flask_admin.contrib.sqla import ModelView
from flask_login import current_user


class PlaceView(ModelView):
    """Customized Place View in order to allow delete places"""

    can_delete = True  # enable model deletion
    column_display_pk = False  # disable primary key displaying
    column_hide_backrefs = False

    can_export = True  # enable model exporting
    column_searchable_list = ["room"]
    column_labels = {
        "building": "Bâtiment",
        "room": "Salle",
    }
    column_list = ["building", "room"]

    def is_accessible(self):
        return (
            current_user.is_active
            and current_user.is_authenticated
            and current_user.has_role("superadmin")
            or current_user.has_role("admin")
        )
