# -*- coding: utf-8 -*-
"""Material main routes.

The routes are the different URLs that the application implements.
"""
from flask import redirect, url_for, request, json
from flask_login import current_user, login_required
import datetime
from app import db
from app.main import main_bp
from app.models import Comment, Material, Reservation, Place, Formation
import app.utils as utils


@main_bp.route("/")
def index():
    """Manage the default URLs."""
    if not current_user.is_authenticated:
        return redirect(url_for("security.login"))
    utils.create_calendar()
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
    added_on = datetime.datetime.strptime(added_on_str, "%Y-%m-%d %H:%M:%S")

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


@main_bp.route("/get/events", methods=["GET"])
@login_required
def get_events():
    reservations = Reservation.query.all()
    formations = Formation.query.all()
    form_name = {}
    form_color = {}
    for formation in formations:
        form_name.update({formation.id: formation.name})
        form_color.update({formation.id: formation.color})
    events = []
    for reservation in reservations:
        am = reservation.am
        pm = reservation.pm
        if am and pm:
            debut = datetime.timedelta(hours=8, minutes=30)
            fin = datetime.timedelta(hours=17, minutes=30)
        elif am and not pm:
            debut = datetime.timedelta(hours=8, minutes=30)
            fin = datetime.timedelta(hours=12, minutes=30)
        elif pm and not am:
            debut = datetime.timedelta(hours=13, minutes=30)
            fin = datetime.timedelta(hours=17, minutes=30)
        start = (
            datetime.datetime.combine(reservation.start_date, datetime.time.min) + debut
        )
        st_obj = start.timestamp() * 1000
        end = datetime.datetime.combine(reservation.end_date, datetime.time.min) + fin
        end_obj = end.timestamp() * 1000
        # st_obj = reservation.start_date.timestamp() * 1000
        # end_obj = reservation.end_date.timestamp() * 1000

        for place in reservation.places:
            event = {
                "resourceId": place.id,
                "title": form_name[int(reservation.formation)],
                "start": st_obj,
                "end": end_obj,
                "id": reservation.id,
                "color": form_color[int(reservation.formation)],
            }
            events.append(event)

    utils.create_calendar()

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
