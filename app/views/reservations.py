"""Reservation view Database Model."""
import datetime

from flask_admin.contrib.sqla import ModelView
from flask_login import current_user
from flask import flash, request
from flask_admin.helpers import is_form_submitted
from app.models import Reservation
import app.utils as utils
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
                if start_date < now:
                    flash("La réservation doit être à une date future !")
                    return False
                if end_date < now:
                    flash("La réservation ne peut pas être passée !")
                    return False
                if not am and not pm:
                    flash("Vous devez choisir les heures de la réservation !")
                    return False

                debut, fin = calculate_start_end_hour(am, pm)

                if am or pm:
                    date_list = date_range_list(start_date, end_date)

                    reserv_list = []
                    id_list = []

                    edit_item = False

                    if len(request.url.split("id=")) == 2:
                        id_list.append(int(request.url.split("id=")[1]))
                        edit_item = True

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
                                            start = datetime.datetime(
                                                year=reser.start_date.year,
                                                month=reser.start_date.month,
                                                day=reser.start_date.day,
                                            )
                                            end = datetime.datetime(
                                                year=reser.end_date.year,
                                                month=reser.end_date.month,
                                                day=reser.end_date.day,
                                            )
                                            hours = calculate_start_end_hour(
                                                reser.am, reser.pm
                                            )
                                            if (
                                                start + hours[0]
                                                <= date + debut
                                                <= end + hours[0]
                                            ):
                                                flash(
                                                    "Il y a déjà une réservation couvrant vos dates pour la salle "
                                                    + pl.room
                                                )
                                                if not edit_item:
                                                    delete_reser(id_list)
                                                return False
                                            elif (
                                                start + hours[1]
                                                <= date + fin
                                                <= end + hours[1]
                                            ):
                                                flash(
                                                    "Il y a déjà une réservation couvrant vos dates pour la salle "
                                                    + pl.room
                                                )
                                                if not edit_item:
                                                    delete_reser(id_list)
                                                return False
                utils.create_calendar()
        return super(ReservationView, self).validate_form(form)


def date_range_list(start_date, end_date):
    # Return list of datetime.date objects (inclusive) between start_date and end_date (inclusive).
    date_list = []
    my_time = datetime.datetime.min.time()
    curr_date = start_date
    while curr_date <= end_date:
        _date = curr_date
        date_list.append(datetime.datetime.combine(_date, my_time))
        curr_date += datetime.timedelta(days=1)
    return date_list


def delete_reser(id_list):
    for id_to_del in id_list:
        Reservation.query.filter(Reservation.id == id_to_del).delete()
        db.session.commit()


def calculate_start_end_hour(am, pm):

    if am and not pm:
        debut = datetime.timedelta(hours=8, minutes=30)
        fin = datetime.timedelta(hours=12, minutes=30)
    elif pm and not am:
        debut = datetime.timedelta(hours=13, minutes=30)
        fin = datetime.timedelta(hours=17, minutes=30)
    else:
        debut = datetime.timedelta(hours=8, minutes=30)
        fin = datetime.timedelta(hours=17, minutes=30)

    return (debut, fin)
