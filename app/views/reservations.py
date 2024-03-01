"""Reservation view Database Model."""
import datetime

from flask_admin.contrib.sqla import ModelView
from flask_login import current_user
from flask import flash
from flask_admin.helpers import is_form_submitted
from app.models import Reservation


class ReservationView(ModelView):
    """Customized Brand View"""

    column_display_pk = False
    create_template = "admin/room_booking.html"
    can_view_details = True

    form_columns = ("formations", "responsable", "places", "start_date", "end_date")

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

    def validate_form(self, form):
        if (
            not str(type(form))
            == "<class 'flask_admin.model.base.BaseModelView.get_action_form.<locals>.ActionForm'>"
        ):
            if (
                not str(type(form))
                == "<class 'flask_admin.model.base.BaseModelView.get_delete_form.<locals>."
                "DeleteForm'>"
            ):
                if is_form_submitted():
                    start_date = form.start_date.data
                    end_date = form.end_date.data
                    resp = form.responsable.data
                    formation = form.formations.data
                    places = form.places.data

                    now = datetime.date.today()

                    if resp is None or resp == "":
                        flash("Il faut un responsable pour la réservation !")
                        return False
                    if formation is None:
                        flash("Il faut une formation pour la réservation !")
                        return False
                    if start_date > end_date:
                        flash("La date de début doit etre antérieur à celle de fin")
                        return False
                    if start_date.date() < now:
                        flash("La réservation doit être à une date future !")
                        return False
                    if end_date.date() < now:
                        flash("La réservation ne peut pas être passée !")
                        return False

                    reservations = Reservation.query.all()
                    for reser in reservations:
                        for place in reser.places:
                            for pl in places:
                                if int(place.id) == int(pl.id):
                                    if reser.start_date < start_date < reser.end_date:
                                        flash(
                                            "Il y a déjà une réservation couvrant vos dates pour la salle "
                                            + pl.room
                                        )
                                        return False
                                    elif reser.start_date < end_date < reser.end_date:
                                        flash(
                                            "Il y a déjà une réservation couvrant vos dates pour la salle "
                                            + pl.room
                                        )
                                        return False
        return super(ReservationView, self).validate_form(form)
