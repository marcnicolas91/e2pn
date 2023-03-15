# -*- coding: utf-8 -*-
"""Material main routes.

The routes are the different URLs that the application implements.
"""

from flask import redirect, url_for, request
from flask_login import current_user, login_required
from flask_security import auth_required

from app import db
from app.main import main_bp
from app.models import Material, Comment


@main_bp.route("/")
@auth_required("")
def index():
    """Manage the default URLs."""
    print("BBBBBB : ", current_user.is_authenticated)
    if not current_user.is_authenticated:
        return redirect(url_for("security.login"))
    else:
        return redirect("/admin")


@main_bp.route("/material/move/", methods=["GET", "POST"])
@login_required
def move_material():
    chosen_place = request.form.get("places")
    material_to_move = request.form.get("ids")

    if (chosen_place or material_to_move) is not None:
        material_ids_to_move = material_to_move.split(",")
        for _id in material_ids_to_move:
            _material = Material.query.filter_by(id=_id).first()
            _material.id_place = chosen_place
            db.session.commit()

    return redirect("/material")


@main_bp.route("/material/search_reference/", methods=["GET", "POST"])
@login_required
def search_reference_material():
    reference_to_search = request.form.get("reference_to_search")
    _material = Material.query.filter_by(reference=reference_to_search).first()
    if _material:
        return redirect("/material/details/?id=" + str(_material.id))
    else:
        return redirect("/")


@main_bp.route("/comment/validate/", methods=["GET", "POST"])
@login_required
def change_comment_status():
    comment_ids = request.args.getlist("commentsids")
    for ids in comment_ids:
        _comments = Comment.query.filter_by(id=ids).first()
        _comments.status = "validé"
        db.session.commit()
    return redirect("/")


@main_bp.route("/comment/remove/", methods=["GET", "POST"])
@login_required
def suppress_comments():
    comment_ids = request.args.getlist("commentsids")
    for id in comment_ids:
        Comment.query.filter_by(id=id).delete()
        db.session.commit()
    return redirect("/")


@main_bp.route("/test")
@auth_required("basic")
def test():
    print(current_user.username)
    return redirect("/material/details/?id=" + str(1))
