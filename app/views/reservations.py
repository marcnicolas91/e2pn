"""Reservation view Database Model."""
from flask_admin.contrib.sqla import ModelView
from flask_login import current_user


class ReservationView(ModelView):
    """Customized Brand View"""

    column_display_pk = False
    create_template = "admin/room_booking.html"
    can_view_details = True

    form_columns = ("formations", "places", "start_date", "end_date", "responsable")

    column_list = form_columns

    column_details_list = form_columns

    def get_save_return_url(self, model, is_created):
        return self.get_url(".create_view")

    def is_accessible(self):
        return (
            current_user.is_active
            and current_user.is_authenticated
            and current_user.has_role("superadmin")
            or current_user.has_role("admin")
        )
