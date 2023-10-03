"""Type views for E2PN."""

from flask_admin.contrib.sqla import ModelView
from flask_login import current_user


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
