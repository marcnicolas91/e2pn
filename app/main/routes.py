# -*- coding: utf-8 -*-
"""Material main routes.

The routes are the different URLs that the application implements.
"""

from flask import render_template, flash, redirect, url_for, g, request, current_app
from flask_login import current_user, login_required

from app import db
from app.main import main_bp
from app.main.forms import MaterialForm, SearchForm
from app.models import Material, Type, Brand, Place


@main_bp.before_app_request
def before_request():
    """Create an instance of the search form class for an authenticated user.

    Instantiate the search form in the before_request handler.
    The @before_request decorator from Flask registers the decorated function
    to be executed right before the view function.

    We need this form object to persist until it can be rendered at the end of the request,
    so we store it in the g container, provided by Flask. This g variable provided by Flask
    is a place where the application can store data that needs to persist through the life
    of a request. Here we are storing the form in g.search_form, so then when the before
    request handler ends and Flask invokes the view function that handles the requested URL,
    the g object is going to be the same, and will still have the form attached to it.

    It’s important to note that this g variable is specific to each request and each client,
    so even if the web server is handling multiple requests at a time for different clients,
    we can still rely on g to work as private storage for each request, independently of what
    goes on in other requests that are handled concurrently.
    """
    if current_user.is_authenticated:
        g.search_form = SearchForm()


@main_bp.route('/')
@main_bp.route('/index')
@login_required
def index():
    """Manage the default URLs."""
    return redirect(url_for('main.materials'))


@main_bp.route('/material/new', methods=['GET', 'POST'])
@login_required
def new_material():
    """Handle the Material form creation."""
    form = MaterialForm()
    if form.validate_on_submit():
        # print("ROOM data = ", form.room.data)
        # print("ROOM Label ", form.room.label)
        # print("ROOM id = ", form.room.id)
        # print('ROOM name = ', form.room.name)
        id_place_dict = db.session.execute(db.session.query(Place.id).filter(Place.building == form.building.data,
                                                                             Place.room == form.room.data))
        id_place = [dict(row) for row in id_place_dict][0]['Place_id']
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
    return render_template('new_material.html', title='New Material', form=form)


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
        'material.html',
        title='Material',
        material=_material,
        reference_length=reference_max_length,
        all_types=all_types,
        all_brands=all_brands,
        all_places=all_places
    )


@main_bp.route('/Materials')
@login_required
def materials():
    """Handle the Materials list display with pagination."""
    reference_length = current_app.config['REFERENCE_LENGTH']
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
        'materials.html',
        title='Materials',
        materials=_materials.items,
        reference_length=reference_length,
        next_url=next_url,
        prev_url=prev_url,
        all_types=all_types,
        all_brands=all_brands,
        all_places=all_places
    )


@main_bp.route('/search')
@login_required
def search():
    """Handle the Material search result display with pagination."""
    reference_length = current_app.config['REFERENCE_LENGTH']
    if not g.search_form.validate():
        return redirect(url_for('main.materials'))
    page = request.args.get('page', 1, type=int)
    _materials, total = material.search(
        g.search_form.q.data,
        page,
        current_app.config['MATERIALS_PER_PAGE']
    )
    next_url = url_for('main.search', q=g.search_form.q.data, page=page + 1) \
        if total > page * current_app.config['MATERIALS_PER_PAGE'] else None
    prev_url = url_for('main.search', q=g.search_form.q.data, page=page - 1) \
        if page > 1 else None

    return render_template(
        'search.html',
        title='Search',
        materials=_materials,
        reference_length=reference_length,
        next_url=next_url,
        prev_url=prev_url
    )
