# -*- coding: utf-8 -*-
"""Material main routes.

The routes are the different URLs that the application implements.
"""
from flask import redirect, url_for, request, json
from flask_login import current_user, login_required
from datetime import datetime, timedelta
from app import db
from app.main import main_bp
from app.models import Comment, Material, Reservation, Place, Formation


@main_bp.route("/")
def index():
    """Manage the default URLs."""
    if not current_user.is_authenticated:
        return redirect(url_for("security.login"))
    return redirect("/admin")


@main_bp.route("/material/move/", methods=["GET", "POST"])
@login_required
def move_material():
    # pylint: disable=missing-function-docstring
    chosen_place = request.form.get("places")
    material_to_move = request.form.get("ids")

    if (chosen_place or material_to_move) is not None:
        material_ids_to_move = material_to_move.split(",")
        for _id in material_ids_to_move:
            _material = Material.query.filter_by(id=_id).first()
            _material.id_place = chosen_place
            db.session.commit()  # pylint:disable=no-member

    return redirect("/material")


@main_bp.route("/material/search_reference/", methods=["GET", "POST"])
@login_required
def search_reference_material():
    # pylint: disable=missing-function-docstring
    reference_to_search = request.form.get("reference_to_search")
    _material = Material.query.filter_by(reference=reference_to_search).first()
    if _material:
        return redirect("/material/details/?id=" + str(_material.id))
    return redirect("/")


@main_bp.route("/comment/validate/", methods=["GET", "POST"])
@login_required
def change_comment_status():
    # pylint: disable=missing-function-docstring
    comment_ids = request.args.getlist("commentsids")
    for ids in comment_ids:
        _comments = Comment.query.filter_by(id=ids).first()
        _comments.status = "validé"
        db.session.commit()  # pylint:disable=no-member
    return redirect("/")


@main_bp.route("/comment/remove/", methods=["GET", "POST"])
@login_required
def suppress_comments():
    # pylint: disable=missing-function-docstring
    comment_ids = request.args.getlist("commentsids")
    for comment_id in comment_ids:
        Comment.query.filter_by(id=comment_id).delete()
        db.session.commit()  # pylint:disable=no-member
    return redirect("/")


@main_bp.route("/comment/validate_edition/", methods=["GET"])
@login_required
def validate_edition():
    # pylint: disable=missing-function-docstring
    comment_id = request.args.get("id_comment")
    material = request.args.get("material")
    comment_txt = request.args.get("comment_txt")
    ens_name = request.args.get("ens_name")
    ens_mail = request.args.get("ens_mail")
    added_on_str = request.args.get("added_on")
    added_on = datetime.strptime(added_on_str, "%Y-%m-%d %H:%M:%S")

    _material = Material.query.filter_by(id=int(material)).first()
    _comments = Comment.query.filter_by(id=comment_id).first()

    _comments.material = _material
    _comments.comment_txt = comment_txt
    _comments.ens_name = ens_name
    _comments.ens_mail = ens_mail
    _comments.status = "validé"
    _comments.added_on = added_on

    db.session.commit()  # pylint:disable=no-member

    return redirect("/")


@main_bp.route("/reservation/new/reservation/reservation/", methods=["GET", "POST"])
@login_required
def validate_reservation():
    day = request.form.get("day")
    am_selected = request.form.get("AM") is not None
    pm_selected = request.form.get("PM") is not None
    debut_date = request.form.get("debutdate")
    fin_date = request.form.get("findate")
    formation = request.form.get("formation")
    responsable = request.form.get("responsable")
    places_to_add = request.form.getlist("places")

    start_hour, end_hour = calculate_hours(day, am_selected, pm_selected)
    start_date = calculate_datetime(debut_date, start_hour)
    end_date = calculate_datetime(fin_date, end_hour)

    reservation = create_reservation(start_date, end_date, formation, responsable)

    add_places_to_reservation(reservation, places_to_add)

    db.session.add(reservation)
    db.session.commit()

    return redirect("/reservation/new")


def calculate_hours(day, am_selected, pm_selected):
    selected_hours = timedelta(hours=8, minutes=30), timedelta(hours=17, minutes=30)
    if day is None:
        if am_selected:
            selected_hours = timedelta(hours=8, minutes=30), timedelta(
                hours=12, minutes=30
            )
        elif pm_selected:
            selected_hours = timedelta(hours=13, minutes=30), timedelta(
                hours=17, minutes=30
            )
    return selected_hours


def calculate_datetime(date_str, time_delta):
    if date_str is not None:
        _start_date = datetime.strptime(date_str, "%Y-%m-%d")
        return _start_date + time_delta
    return None


def create_reservation(start_date, end_date, formation, responsable):
    return Reservation(
        start_date=start_date,
        end_date=end_date,
        formation=formation,
        responsable=responsable,
    )


def add_places_to_reservation(reservation, places_to_add):
    for place_id in places_to_add:
        _place = Place.query.filter_by(id=int(place_id)).first()
        if _place:
            reservation.places.append(_place)


@main_bp.route("/get/events", methods=["GET"])
@login_required
def get_events():
    reservations = Reservation.query.all()
    formations = Formation.query.all()
    form = {}
    for formation in formations:
        form.update({formation.id: formation.name})

    events = []
    for reservation in reservations:
        st_obj = reservation.start_date.timestamp() * 1000
        end_obj = reservation.end_date.timestamp() * 1000

        for place in reservation.places:
            event = {
                "resourceId": place.id,
                "title": form[int(reservation.formation)],
                "start": st_obj,
                "end": end_obj,
                "id": reservation.id,
            }
            events.append(event)

    return json.dumps(events)


@main_bp.route("/get/resources", methods=["GET"])
@login_required
def get_resources():

    places = Place.query.all()
    resources = []

    for place in places:
        resource = {
            "id": place.id,
            "title": place.building + " : " + place.room,
            "type1": place.room,
            "type2": place.building,
        }
        resources.append(resource)

    return json.dumps(resources)
