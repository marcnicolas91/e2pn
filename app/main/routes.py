# -*- coding: utf-8 -*-
"""Material main routes.

The routes are the different URLs that the application implements.
"""

from datetime import datetime

from flask import redirect, url_for, request
from flask_login import current_user, login_required

from app import db
from app.main import main_bp
from app.models import Comment, Material


@main_bp.route("/")
def index():
    """Manage the default URLs."""
    if not current_user.is_authenticated:
        return redirect(url_for("security.login"))
    else:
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
            db.session.commit()  #pylint:disable=no-member

    return redirect("/material")


@main_bp.route("/material/search_reference/", methods=["GET", "POST"])
@login_required
def search_reference_material():
    # pylint: disable=missing-function-docstring
    reference_to_search = request.form.get("reference_to_search")
    _material = Material.query.filter_by(reference=reference_to_search).first()
    if _material:
        return redirect("/material/details/?id=" + str(_material.id))
    else:
        return redirect("/")


@main_bp.route("/comment/validate/", methods=["GET", "POST"])
@login_required
def change_comment_status():
    # pylint: disable=missing-function-docstring
    comment_ids = request.args.getlist("commentsids")
    for ids in comment_ids:
        _comments = Comment.query.filter_by(id=ids).first()
        _comments.status = "validé"
        db.session.commit()  #pylint:disable=no-member
    return redirect("/")


@main_bp.route("/comment/remove/", methods=["GET", "POST"])
@login_required
def suppress_comments():
    # pylint: disable=missing-function-docstring
    comment_ids = request.args.getlist("commentsids")
    for id in comment_ids:
        Comment.query.filter_by(id=id).delete()
        db.session.commit()  #pylint:disable=no-member
    return redirect("/")


@main_bp.route("/comment/validate_edition/", methods=["GET"])
@login_required
def validate_edition():
    # pylint: disable=missing-function-docstring
    id_comment = request.args.get("id_comment")
    material = request.args.get("material")
    comment_txt = request.args.get("comment_txt")
    ens_name = request.args.get("ens_name")
    ens_mail = request.args.get("ens_mail")
    added_on_str = request.args.get("added_on")
    added_on = datetime.strptime(added_on_str, "%Y-%m-%d %H:%M:%S")

    _material = Material.query.filter_by(id=int(material)).first()
    _comments = Comment.query.filter_by(id=id_comment).first()

    _comments.material = _material
    _comments.comment_txt = comment_txt
    _comments.ens_name = ens_name
    _comments.ens_mail = ens_mail
    _comments.status = "validé"
    _comments.added_on = added_on

    db.session.commit()  #pylint:disable=no-member

    return redirect("/")
