"""Comments view Database Model."""

from flask_admin import BaseView, expose
from flask_admin.contrib.sqla import ModelView
from flask_login import current_user


class ReservationView(ModelView):
    """Customized Brand View"""

    create_template = "admin/room_booking.html"

    @expose("/new")
    def create_form(self):
        form = super(ReservationView, self).create_form()
        print(form.start_date)
        print(form.responsable)
        print(form.formations)
        return form

    def is_accessible(self):
        return (
            current_user.is_active
            and current_user.is_authenticated
            and current_user.has_role("superadmin")
            or current_user.has_role("admin")
        )

