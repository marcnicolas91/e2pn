# -*- coding: utf-8 -*-
"""Material main routes.

The routes are the different URLs that the application implements.
"""

from flask import render_template, flash, redirect, url_for, g, request, current_app
from flask_login import current_user, login_required

from app import db
from app.main import main_bp
from app.main.forms import MaterialForm
from app.models import Material, Type, Brand, Place, Comment


@main_bp.route('/')
@main_bp.route('/index')
def index():
    """Manage the default URLs."""
    if not current_user.is_authenticated:
        return redirect(url_for('auth.login'))
    else:
        return redirect("/admin")


@main_bp.route('/material/new', methods=['GET', 'POST'])
@login_required
def new_material():
    """Handle the Material form creation."""
    form = MaterialForm()
    if form.validate_on_submit():
        id_place_dict = db.session.execute(db.session.query(Place.id).filter(Place.building == form.building.data,
                                                                             Place.room == form.room.data)).fetchone()
        for row in id_place_dict:
            id_place = row

        _material = Material()
        _material.reference = form.reference.data
        _material.status = form.status.data
        _material.id_brand = form.brand.data
        _material.type = form.type.data
        _material.id_place = id_place

        db.session.add(_material)
        db.session.commit()
        flash('A new material is now in database!')
        return redirect(url_for('main.materials'))
    return render_template('.new_material.html', title='New Material', form=form)


@main_bp.route('/material/<path:id>')
@login_required
def material(id):  # pylint: disable=redefined-builtin, invalid-name
    """Handle the Material display."""
    reference_max_length = 250  # See models.Material
    _material = Material.query.filter_by(id=id).first()
    all_types = db.session.query(Type.id_type, Type.name).all()
    all_brands = db.session.query(Brand.id_brand, Brand.name).all()
    all_places = db.session.query(Place.id, Place.room, Place.building).all()

    return render_template(
        '.material.html',
        title='Material',
        material=_material,
        text_length=reference_max_length,
        all_types=all_types,
        all_brands=all_brands,
        all_places=all_places
    )


@main_bp.route('/Materials')
@login_required
def materials():
    """Handle the Materials list display with pagination."""
    text_length = current_app.config['TEXT_LENGTH']
    page = request.args.get('page', 1, type=int)
    _materials = Material.query.paginate(
        page,
        current_app.config['MATERIALS_PER_PAGE'],
        False
    )
    all_types = db.session.query(Type.id_type, Type.name).all()
    all_brands = db.session.query(Brand.id_brand, Brand.name).all()
    all_places = db.session.query(Place.id, Place.room, Place.building).all()

    next_url = url_for('main.materials', page=_materials.next_num) \
        if _materials.has_next else None
    prev_url = url_for('main.materials', page=_materials.prev_num) \
        if _materials.has_prev else None

    return render_template(
        '.materials.html',
        title='Materials',
        materials=_materials.items,
        text_length=text_length,
        next_url=next_url,
        prev_url=prev_url,
        all_types=all_types,
        all_brands=all_brands,
        all_places=all_places
    )


@main_bp.route("/material/move/", methods=['GET', 'POST'])
@login_required
def move_material():
    chosen_place = request.form.get('places')
    material_to_move = request.form.get('ids')

    if (chosen_place or material_to_move) is not None:
        material_ids_to_move = material_to_move.split(",")
        for _id in material_ids_to_move:
            _material = Material.query.filter_by(id=_id).first()
            _material.id_place = chosen_place
            db.session.commit()

    return redirect("/material")


@main_bp.route("/material/search_reference/", methods=['GET', 'POST'])
@login_required
def search_refence_material():
    reference_to_search = request.form.get('reference_to_search')
    _material = Material.query.filter_by(reference=reference_to_search).first()
    if _material:
        return redirect("/material/details/?id="+str(_material.id))
    else:
        return redirect("/")


@main_bp.route("/comment/validate/", methods=['GET', 'POST'])
@login_required
def change_comment_status():
    comment_ids = request.args.getlist('commentsids')
    for ids in comment_ids:
        _comments = Comment.query.filter_by(id=ids).first()
        _comments.status = "validé"
        db.session.commit()
    return redirect("/")


@main_bp.route("/comment/remove/", methods=['GET', 'POST'])
@login_required
def suppress_comments():
    comment_ids = request.args.getlist('commentsids')
    for id in comment_ids:
        Comment.query.filter_by(id=id).delete()
        db.session.commit()
    return redirect("/")