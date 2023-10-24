"""Formation view Database Model."""

from flask_admin.contrib.sqla import ModelView
from flask_login import current_user


class FormationView(ModelView):
    """Customized Formation View"""

    def is_accessible(self):
        return (
            current_user.is_active
            and current_user.is_authenticated
            and current_user.has_role("superadmin")
            or current_user.has_role("admin")
        )
