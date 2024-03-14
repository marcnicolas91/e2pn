"""Reservation view Database Model."""
import datetime

from flask_admin.contrib.sqla import ModelView
from flask_login import current_user
from flask import flash
from flask_admin.helpers import is_form_submitted
from app.models import Reservation
from app import db


class ReservationView(ModelView):
    """Customized Brand View"""

    column_display_pk = False
    create_template = "admin/room_booking_create.html"
    list_template = "admin/room_booking_list.html"
    can_view_details = True

    form_columns = (
        "formations",
        "responsable",
        "places",
        "start_date",
        "end_date",
        "am",
        "pm",
    )

    column_labels = {
        "am": "Matinée",
        "pm": "Après-midi",
        "places": "Lieux",
        "start_date": "Date de début",
        "end_date": "Date de fin",
    }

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
        ) and (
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
                am = form.am.data
                pm = form.pm.data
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

                if am and pm:
                    debut = datetime.timedelta(hours=8, minutes=30)
                    fin = datetime.timedelta(hours=17, minutes=30)
                elif am and not pm:
                    debut = datetime.timedelta(hours=8, minutes=30)
                    fin = datetime.timedelta(hours=12, minutes=30)
                elif pm and not am:
                    debut = datetime.timedelta(hours=13, minutes=30)
                    fin = datetime.timedelta(hours=17, minutes=30)

                if am or pm:
                    date_list = date_range_list(start_date, end_date)

                    reserv_list = []
                    id_list = []

                    form.start_date.data = date_list[0] + debut
                    form.end_date.data = date_list[0] + fin

                    for date in date_list[1:]:
                        reserv = Reservation()
                        reserv.start_date = date + debut
                        reserv.end_date = date + fin
                        reserv.responsable = resp
                        reserv.formation = formation.id
                        reserv.places = places
                        reserv.am = am
                        reserv.pm = pm
                        db.session.add(reserv)
                        db.session.commit()
                        reserv_list.append(reserv)
                        id_list.append(reserv.id)

                reservations = Reservation.query.all()
                for reser in reservations:

                    for place in reser.places:
                        for pl in places:
                            if int(place.id) == int(pl.id):
                                if reser.id not in id_list:
                                    if am or pm:
                                        for date in date_list:
                                            if (
                                                reser.start_date
                                                <= date + debut
                                                <= reser.end_date
                                            ):
                                                flash(
                                                    "AA Il y a déjà une réservation couvrant vos dates pour la salle "
                                                    + pl.room
                                                )
                                                delete_reser(id_list)
                                                return False
                                            elif (
                                                reser.start_date
                                                <= date + fin
                                                <= reser.end_date
                                            ):
                                                flash(
                                                    "AA Il y a déjà une réservation couvrant vos dates pour la salle "
                                                    + pl.room
                                                )
                                                delete_reser(id_list)
                                                return False
                                else:
                                    if reser.start_date < start_date < reser.end_date:
                                        flash(
                                            "Il y a déjà une réservation couvrant vos dates pour la salle "
                                            + pl.room
                                        )
                                        return False
                                    elif reser.start_date <= end_date <= reser.end_date:
                                        flash(
                                            "Il y a déjà une réservation couvrant vos dates pour la salle "
                                            + pl.room
                                        )
                                        return False

        return super(ReservationView, self).validate_form(form)


def date_range_list(start_date, end_date):
    # Return list of datetime.date objects (inclusive) between start_date and end_date (inclusive).
    date_list = []
    my_time = datetime.datetime.min.time()
    curr_date = start_date
    while curr_date <= end_date:
        _date = curr_date.date()
        date_list.append(datetime.datetime.combine(_date, my_time))
        curr_date += datetime.timedelta(days=1)
    return date_list


def delete_reser(id_list):
    for id_to_del in id_list:
        Reservation.query.filter(Reservation.id == id_to_del).delete()
        db.session.commit()
