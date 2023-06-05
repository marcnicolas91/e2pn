# -*- coding: utf-8 -*-
"""Material Database Model."""

from datetime import datetime
import os
import pyqrcode
from reportlab.pdfgen import canvas
from reportlab.lib.pagesizes import A4
import uuid

from config import Config
from flask import current_app, redirect, url_for, request, send_file
from flask_admin import AdminIndexView, expose, BaseView
from flask_admin.contrib.sqla import ModelView
from flask_admin.contrib.sqla.filters import BaseSQLAFilter
from flask_login import current_user
from flask_security.models import fsqla
from flask_security import hash_password
from jinja2.utils import markupsafe
from wtforms import validators
from wtforms.validators import Regexp

from app import db

basedir = os.path.abspath(os.path.dirname(__file__))
assets_filepath = os.path.join(basedir, "assets/")

status_Enum = db.Enum(
    "fonctionnel", "inconnu", "défectueux", "défaillant", name="status"
)
status_Comment_Enum = db.Enum("en attente", "validé", "archivé")

# TODO: À définir dans `config/Config()` en récupérant le contexte de l'application
# cf #70 (https://gitlab.in2p3.fr/Web-IJCLab/e2pn/-/issues/70)
ITEMS_PER_PAGE = 1000


def create_one_qrcode(_id):
    """
    Crée le QRCode d'un Material pointant vers sa page d'édition.

    Parameters
    ----------
    _id : str
        Id du Material dont on veut créer le QRCode.

    Returns
    -------
    str
        le nom du fichier du QRCode ('qrcode/material_id_N.png').
    """

    filename_thumb = f"qrcode/material_id_{_id}_thumb.png"
    filename = f"qrcode/material_id_{_id}.png"
    filepath_thumb = assets_filepath + filename_thumb
    filepath = assets_filepath + filename
    url_qrcode = Config.URL_SERVER + "material/details/?id=" + _id

    qrcode = pyqrcode.create(url_qrcode)
    qrcode.png(filepath, scale=1)
    qrcode.png(filepath_thumb, scale=1)
    return filename


# Define models for the users and user roles
class RoleModel(fsqla.FsRoleMixin, db.Model):
    __tablename__ = "role"
    id = db.Column(db.Integer(), primary_key=True)
    name = db.Column(db.String(80), unique=True)
    description = db.Column(db.String(255))
    permissions = db.Column(db.UnicodeText)

    def __str__(self):
        return self.name


class UserModel(fsqla.FsUserMixin, db.Model):
    """Define a User with its password management.

    The mixin class 'FsUserMixin' is provided by Flask-Security-Too; it gives
    some generic implementations that are appropriate for our user model class.
    """

    __tablename__: str = "user"

    roles = db.relationship(
        "RoleModel", secondary="roles_users", backref=db.backref("user", lazy="dynamic")
    )

    def __repr__(self):  # noqa: D105
        return f"<User {self.username}>"

    def __str__(self):
        return self.username


class RolesUsers(db.Model):
    __tablename__ = "roles_users"
    id = db.Column(db.Integer(), primary_key=True)
    user_id = db.Column("user_id", db.Integer(), db.ForeignKey("user.id"))
    role_id = db.Column("role_id", db.Integer(), db.ForeignKey("role.id"))


class Owner(db.Model):
    """Define a Owner."""

    __tablename__ = "Owner"
    id_owner = db.Column(db.Integer(), primary_key=True)
    name = db.Column(db.String(15))

    def __str__(self):
        return self.name


class Place(db.Model):
    """Define a Place."""

    __tablename__ = "Place"

    id = db.Column(db.Integer, primary_key=True)
    building = db.Column(db.String(10), nullable=False, default="Bat.100")
    room = db.Column(db.String(25), nullable=False, default="réserve")

    def __repr__(self):  # noqa: D105
        return f"<Place {self.id} - {self.building} - {self.room}>"

    def __str__(self):
        return self.building + " - " + self.room


class Stored(db.Model):
    """Associate a Material with a Place.

    A Material can be used in many Places, and a Place can store many Materials.
    'Stored.id_material' is the foreign key of the relationship between Material
    and Stored.
    'Stored.id_place' is the foreign key of the relationship between Place
    and Stored.
    """

    __tablename__ = "Stored"

    id_material = db.Column(db.Integer)
    id_place = db.Column(db.Integer)
    booked_on = db.Column(db.DateTime)
    who = db.Column(db.String(25))
    why = db.Column(db.String(30))

    db.ForeignKeyConstraint(["id_material"], ["material.id"], name="fk_Stored_Material")
    db.ForeignKeyConstraint(["id_place"], ["place.id"], name="fk_Stored_Place")

    __table_args__ = (
        db.PrimaryKeyConstraint("id_place", "id_material", "booked_on"),
        {},
    )

    def __repr__(self):  # noqa: D105
        return f"<Stored {self.id_material}-{self.id_place}>"


# pylint: disable=too-few-public-methods
class Comment(db.Model):
    """Define a Comment.

    A Material has many Comments, and a Comment has one Material.
    'Comment.id_material' is the foreign key of the relationship between Material
    and Comment.
    """

    __tablename__ = "Comment"

    id = db.Column(db.Integer, primary_key=True)
    id_material = db.Column(
        db.Integer, db.ForeignKey("Material.id", ondelete="CASCADE", onupdate="CASCADE")
    )

    comment_txt = db.Column(db.Text, nullable=False)
    ens_name = db.Column(db.String(25))
    ens_mail = db.Column(db.String(45))
    status = db.Column(status_Comment_Enum)
    added_on = db.Column(db.DateTime, nullable=False, default="")

    __table_args__ = (
        db.CheckConstraint("status IN ('en attente', 'validé', 'archivé')"),
    )

    def __repr__(self):  # noqa: D105
        return f"<Comment {self.id}-{self.status}>"


# pylint: disable=too-few-public-methods
class Repair(db.Model):
    """Define a Repair.

    A Material has many Repairs, and a Repair is for one Material.
    'Repair.id_material' is the foreign key of the relationship between Material
    and Repair.
    """

    __tablename__ = "Repair"

    id = db.Column(db.Integer, primary_key=True)
    id_material = db.Column(
        db.Integer, db.ForeignKey("Material.id", ondelete="CASCADE", onupdate="CASCADE")
    )
    added = db.Column(db.DateTime, nullable=False, default="2022-01-01")
    repaired = db.Column(db.DateTime, nullable=True)
    status = db.Column(db.String(15), nullable=False, default="")

    __table_args__ = (
        db.CheckConstraint("status IN ('', 'en panne', 'en réparation', 'réparé')"),
        db.CheckConstraint("added < repaired"),
    )

    def __repr__(self):  # noqa: D105
        return f"<Repair {self.id}-{self.status}>"


# pylint: disable=too-few-public-methods
class Brand(db.Model):
    """Define a Brand.

    Each Material is sold by a Brand and a Brand builds many Materials.
    'Material.id_brand' is the foreign key of the relationship between Material
    and Brand.
    """

    __tablename__ = "Brand"

    id_brand = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(20), nullable=False, default="")

    def __str__(self):
        return self.name


# pylint: disable=too-few-public-methods
class Type(db.Model):
    """Define a material Type.

    Each Material is characterised by a Type and a Type specify many Materials.
    'Material.id_type' is the foreign key of the relationship between Material
    and Type.
    """

    __tablename__ = "Type"

    id_type = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(20), nullable=False, default="")
    subtype_of = db.Column(db.Integer)

    __table_args__ = (db.PrimaryKeyConstraint("id_type"),)

    def __str__(self):
        return self.name


class TypeView(db.Model):
    """Define TypeView model to get specification from the sql view TypeView."""

    __tablename__ = "Type_view"

    id_type = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(20))
    subtype_of = db.Column(db.Integer)
    specification = db.Column(db.String, name="specification")

    def __str__(self):
        return self.specification


class TypeLOV(db.Model):
    """Define Type LOV (List Of Values) model to get specification from
    the SQL view Type_lov."""

    __tablename__ = "Type_lov"

    id_type = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(20))
    subtype_of = db.Column(db.Integer)
    specification = db.Column(db.String, name="specification")

    def __str__(self):
        return self.specification


class Material(db.Model):
    """Define a Material with some searchable attributs.

    - Many to One relations:
      + Material <- 1..* ----- 1 -> Brand
      + Material <- 1..* ----- 1 -> Type
    - One to Many relations:
      + Material <- 1 ------1..* -> Repair
      + Material <- 1 ------1..* -> Comment
    - Many to Many relations (Association Object):
      + Material <- 1 --- 1..* - Stored - 1..* --- 1 -> Place
    """

    __tablename__ = "Material"

    id = db.Column(db.Integer, primary_key=True)
    reference = db.Column(db.String(15), nullable=False)
    type = db.Column(
        db.Integer, db.ForeignKey(TypeLOV.id_type), nullable=False, default=1
    )
    types = db.relationship(TypeLOV)
    model = db.Column(db.String(15))
    status = db.Column(status_Enum)

    id_brand = db.Column(
        db.Integer, db.ForeignKey(Brand.id_brand), nullable=False, default=""
    )
    brand = db.relationship(Brand)

    serial_id = db.Column(db.String(35), nullable=True)

    id_place = db.Column(
        db.Integer, db.ForeignKey(Place.id), nullable=True, default="1"
    )
    places = db.relationship(Place)

    id_owner = db.Column(
        db.Integer,
        db.ForeignKey(Owner.id_owner),
    )
    owner = db.relationship(Owner)

    inventory_date = db.Column(db.String(15))
    added_on = db.Column(db.DateTime, nullable=False, default=datetime.now)

    qrcode_path = db.Column(db.String(250), unique=True)

    comments = db.relationship(Comment, backref="material")
    comment = db.Column(db.String(100), nullable=True)

    def __str__(self):
        return self.reference


class FilterStatusNotDefaillant(BaseSQLAFilter):
    def apply(self, query, value, alias=None):
        if value != "0":
            return query.filter(self.column == "défaillant")
        else:
            return query.filter(self.column != "défaillant")

    def operation(self):
        return "défaillant ?"


class MaterialsAdminIndexView(AdminIndexView):
    """Customized admin index view for Materials application

    Default administrative interface index page when visiting the /admin/ URL.
    """

    # Flask-Login integration
    # TODO migrate to Flask-Security?
    #  (https://flask-admin.readthedocs.io/en/v1.6.0/introduction/#using-flask-security)
    def is_accessible(self):
        return current_user.is_authenticated

    def inaccessible_callback(self, name, **kwargs):
        return redirect(url_for("main.index"))


class MaterialModelView(ModelView):
    column_display_pk = False
    can_view_details = True
    details_template = "admin/material_details.html"
    column_list = [
        "reference",
        "brand",
        "types",
        "model",
        "status",
        "places",
        "owner",
        "inventory_date",
        "serial_id",
        "comments",
        "qrcode_path",
    ]
    column_sortable_list = [
        "reference",
        ("brand", "brand.name"),
        ("types", "types.specification"),
        "model",
        "status",
        ("places", "places.room"),
        ("owner", "owner.name"),
        "inventory_date",
        "serial_id",
        ("comments", "comments.comment_txt"),
    ]

    column_labels = {
        "reference": "Référence",
        "brand": "Marque",
        "types": "Type",
        "model": "Modèle",
        "status": "Status",
        "places": "Lieux",
        "owner": "Propriétaire",
        "inventory_date": "Date d'inventaire",
        "serial_id": "Numéro de série",
        "comments": "Commentaires",
        "qrcode_path": "QRCode",
    }

    column_hide_backrefs = False

    form_args = {
        "reference": {"label": "Reference", "validators": [validators.DataRequired()]},
    }
    form_columns = (
        "reference",
        "brand",
        "types",
        "model",
        "status",
        "places",
        "owner",
        "inventory_date",
        "serial_id",
        "comments",
        "qrcode_path",
    )
    form_excluded_columns = ("added_on",)

    form_ajax_refs = {
        "brand": {"fields": (Brand.name,)},
        "types": {"fields": (TypeLOV.specification,)},
        "places": {"fields": (Place.room, Place.building)},
        "owner": {"fields": (Owner.name,)},
        "comments": {"fields": (Comment.comment_txt,)},
    }

    column_details_list = form_columns
    column_searchable_list = [
        "reference",
        "brand.name",
        "types.specification",
        "model",
        "status",
        "places.room",
        "owner.name",
        "serial_id",
        "comments.comment_txt",
    ]

    column_filters = (
        FilterStatusNotDefaillant(
            Material.status, "status défailllant", options=(("1", "Oui"), ("0", "Non"))
        ),
        "reference",
        "serial_id",
        "types.specification",
        "places",
        "status",
    )
    page_size = ITEMS_PER_PAGE
    can_set_page_size = True

    def _list_thumbnail(view, context, model, name):
        if not model.qrcode_path:
            return markupsafe.Markup("<p>&#8709;</p>")
        return markupsafe.Markup(
            '<a href="%s" target="_blank"><p>&#10004 </p<a>'
            % (url_for("static", filename=model.qrcode_path))
        )

    def _html_link_reference(self, context, model, name):
        material_url = f"{request.host_url}material/details/?id={model.id}"
        return markupsafe.Markup(f"<a href={material_url}>{model.reference}</a>")

    def _show_last_comment(self, context, model, name):
        if model.comments:
            return markupsafe.Markup(f"{model.comments[-1].comment_txt}")

    column_formatters = {
        "qrcode_path": _list_thumbnail,
        "reference": _html_link_reference,
        "comments": _show_last_comment,
    }

    def on_form_prefill(self, form, id):
        if not current_user.has_role("superadmin") and not current_user.has_role(
            "admin"
        ):
            form.reference.render_kw = {"disabled": "disabled"}
            form.brand.render_kw = {"disabled": "disabled"}
            form.types.render_kw = {"disabled": "disabled"}
            form.model.render_kw = {"disabled": "disabled"}
            form.places.render_kw = {"disabled": "disabled"}
            form.owner.render_kw = {"disabled": "disabled"}
            form.inventory_date.render_kw = {"disabled": "disabled"}
            form.serial_id.render_kw = {"disabled": "disabled"}
            form.qrcode_path.render_kw = {"disabled": "disabled"}

    def inaccessible_callback(self, name, **kwargs):
        return redirect(url_for("security.login", next=request.url))

    def is_accessible(self):
        if current_user.is_anonymous:
            return False
        if current_user.has_role("superadmin") or current_user.has_role("admin"):
            self.can_export = True
            self.can_create = True
            self.can_delete = True
            self.can_edit = True
            self.can_view_details = True

        if current_user.has_role("enseignant"):
            self.can_export = False
            self.can_create = False
            self.can_delete = False
            self.can_edit = False
            self.can_view_details = True

        return True

    from flask_admin.actions import action

    @action("export_qrcode", "Export QR Code")
    def action_export_qrcode(self, ids):

        NB_QRCODES_PER_PAGE = 28
        NB_QRCODE_PER_LINE = 4

        file_n = assets_filepath + "qrcode.pdf"
        c1 = canvas.Canvas(file_n, pagesize=A4)
        y_inter = 115
        y_dep = 85
        x_dep = 50

        xs = [
            x_dep,
            x_dep + ((A4[0] / 4) - 20),
            x_dep + 2 * ((A4[0] / 4) - 20),
            x_dep + 3 * ((A4[0] / 4) - 20),
        ]
        ys = [
            A4[1] - y_dep,  # A4[1] - 120,
            A4[1] - (y_dep + y_inter),  # A4[1] - 235,
            A4[1] - (y_dep + 2 * y_inter),  # A4[1] - 345,
            A4[1] - (y_dep + 3 * y_inter),  # A4[1] - 455,
            A4[1] - (y_dep + 4 * y_inter),  # A4[1] - 565,
            A4[1] - (y_dep + 5 * y_inter),  # A4[1] - 675,
            A4[1] - (y_dep + 6 * y_inter),  # A4[1] - 785
        ]
        nb_pages = int(len(ids) / 28) + 1
        tab_ids = []
        for i in range(nb_pages):
            tab_ids.append([])
            for j in range(NB_QRCODES_PER_PAGE):
                tab_ids[i].append(0)

        nb_qrcode_page = 0
        nbpage = 0
        for _id in ids:
            if nb_qrcode_page > NB_QRCODES_PER_PAGE - 1:
                nbpage += 1
                nb_qrcode_page = 0
            tab_ids[nbpage][nb_qrcode_page] = _id
            nb_qrcode_page += 1

        for page in range(nb_pages):
            for qrcode in range(NB_QRCODES_PER_PAGE):
                if tab_ids[page][qrcode] == 0:
                    break
                num_line = qrcode % NB_QRCODE_PER_LINE
                num_col = int(qrcode / NB_QRCODE_PER_LINE)
                _material = Material.query.get(tab_ids[page][qrcode])
                x = xs[num_line]
                y = ys[num_col]
                c1.drawString(x + 5, y - 9, _material.reference)
                filename = os.path.abspath(
                    current_app.root_path + "/assets/" + _material.qrcode_path
                )
                c1.drawImage(filename, x, y)

            c1.showPage()
        c1.save()
        qrcodes_filename = (
            "qrcodes_from_" + str(ids[0]) + "_to_" + str(ids[-1]) + ".pdf"
        )
        return send_file(file_n, as_attachment=True, download_name=qrcodes_filename)

    @action(
        "moving",
        "Moving material",
        "Are you sure you want to move selected material(s)?",
    )
    def action_move(self, ids):
        _places = db.session.query(Place).all()
        return self.render("admin/material_move.html", places=_places, ids=ids)

    @action("generate_qrcode", "Generate Qrcode")
    def action_generate_qrcode(self, ids):
        # En attendant de pouvoir afficher tous les Material sur la meme page
        # on génère tous les QRCodes quelque soit la sélection cochée
        ids = db.session.query(Material.id).all()
        for _id in ids:
            id_number = str(_id[0])
            filename_qrcode = create_one_qrcode(id_number)
            _material = Material.query.filter_by(id=id_number).first()
            _material.qrcode_path = filename_qrcode
            db.session.commit()

    def after_model_change(self, form, model, is_created):
        if is_created:
            _id = db.session.query(Material.id).order_by(Material.id.desc()).first()
            id_number = str(_id[0])
            filename_qrcode = create_one_qrcode(id_number)
            _material = Material.query.filter_by(id=id_number).first()
            _material.qrcode_path = filename_qrcode
            db.session.commit()


class PlaceModelView(ModelView):
    """Customized Place View in order to allow delete places"""

    can_delete = True  # enable model deletion
    column_display_pk = False  # disable primary key displaying
    column_hide_backrefs = True

    can_export = True  # enable model exporting
    column_searchable_list = ["room"]
    column_labels = {
        "building": "Bâtiment",
        "room": "Salle",
    }

    def is_accessible(self):
        return (
            current_user.is_active
            and current_user.is_authenticated
            and current_user.has_role("superadmin")
            or current_user.has_role("admin")
        )


class BrandModelView(ModelView):
    """Customized Brand View"""

    page_size = 10
    column_display_pk = False  # disable primary key displaying
    column_hide_backrefs = True

    can_export = True  # enable model exporting
    column_searchable_list = ["name"]

    column_labels = {"name": "Marque"}

    def is_accessible(self):
        return (
            current_user.is_active
            and current_user.is_authenticated
            and current_user.has_role("superadmin")
            or current_user.has_role("admin")
        )


class TypeModelView(ModelView):
    """Customized Type View in order to allow delete places"""

    can_delete = True  # enable model deletion
    column_display_pk = True  # enable primary key displaying
    column_hide_backrefs = True

    can_export = True  # enable model exporting
    column_searchable_list = ["name"]

    def is_accessible(self):
        return (
            current_user.is_active
            and current_user.is_authenticated
            and current_user.has_role("superadmin")
            or current_user.has_role("admin")
        )


class OwnerModelView(ModelView):
    """Customized Owner View in order to allow delete places"""

    can_delete = True  # enable model deletion
    column_display_pk = False  # disable primary key displaying
    column_hide_backrefs = True

    can_export = True  # enable model exporting
    column_searchable_list = ["name"]
    column_labels = {"name": "Nom"}

    def is_accessible(self):
        return (
            current_user.is_active
            and current_user.is_authenticated
            and current_user.has_role("superadmin")
            or current_user.has_role("admin")
        )


# Customized admin interface
class CustomUserView(ModelView):
    """Customized admin User views"""

    create_template = "admin/user_create.html"
    edit_template = "admin/user_edit.html"

    column_labels = {
        "username": "Nom",
        "email": "Mail",
        "roles": "Rôle",
    }

    column_list = ["username", "email", "roles"]
    column_searchable_list = ("username",)
    column_filters = ("username", "email", "roles")

    form_columns = ("username", "email", "roles", "password")
    column_details_list = form_columns
    can_view_details = True

    form_args = {
        "username": {"validators": [validators.InputRequired()]},
        "password": {
            "validators": [
                validators.length(
                    8, 20, message="Le mot de passe doit faire entre 8 et 20 caracteres"
                ),
                Regexp(
                    "^[a-zA-Z0-9!#_$]{8,20}",
                    message="Le mdp doit comporter que des chiffres, "
                    "des lettres ou des caractères spéciaux parmis !, #, _, $",
                ),
            ]
        },
        "email": {
            "validators": [
                Regexp(
                    "^[a-zA-Z0-9-\\.]+@([a-zA-Z0-9-]+\\.)+[a-zA-Z0-9-]{2,4}$",
                    message="L'adresse mail doit comporter un @ et un .",
                )
            ]
        },
    }


class UserAdmin(CustomUserView):
    def is_accessible(self):
        if current_user.is_anonymous:
            return False
        if current_user.has_role("superadmin") or current_user.has_role("admin"):
            self.can_export = True
            self.can_create = True
            self.can_delete = True
            self.can_edit = True
            self.can_view_details = True

        if current_user.has_role("enseignant"):
            self.can_export = False
            self.can_create = False
            self.can_delete = False
            self.can_edit = False
            self.can_view_details = False

        return True

    def is_visible(self):
        return current_user.has_role("superadmin") or current_user.has_role("admin")

    def on_model_change(self, form, model, is_created):
        _user = UserModel.query.filter_by(username=form.username.data).first()
        if _user.fs_uniquifier is None:
            _user.fs_uniquifier = uuid.uuid4().hex
        _user.password = hash_password(form.password.data)
        _user.active = True
        return super().on_model_change(form, model, is_created)


class TypeViewModelView(ModelView):
    """Customized TypeView View in order to allow delete places"""

    can_edit = False
    can_delete = False
    column_display_pk = False
    can_create = False
    can_export = False
    column_searchable_list = ["specification"]
    column_exclude_list = ["name", "subtype_of"]
    column_labels = {
        "specification": "Spécification",
    }

    def is_accessible(self):

        if current_user.has_role("superadmin"):
            self.can_export = True
            self.can_create = True
            self.can_delete = True
            self.can_edit = True
        else:
            self.can_export = False
            self.can_create = True
            self.can_delete = False
            self.can_edit = False
        return (
            current_user.is_active
            and current_user.is_authenticated
            and current_user.has_role("superadmin")
            or current_user.has_role("admin")
        )


class CommentsModelView(ModelView):

    column_list = [
        "material",
        "comment_txt",
        "ens_name",
        "ens_mail",
        "status",
        "added_on",
    ]

    column_labels = {
        "material": "Matériel",
        "comment_txt": "Commentaires",
        "ens_name": "Nom de l'enseignant",
        "ens_mail": "Mail de l'enseignant",
        "added_on": "Ajouté le",
    }

    form_columns = (
        "material",
        "comment_txt",
        "ens_name",
        "ens_mail",
        "status",
        "added_on",
    )

    form_args = {
        "material": {"validators": [validators.DataRequired()]},
    }

    can_view_details = True
    column_details_list = form_columns

    def get_save_return_url(self, model, is_created=False):
        """Return url where user is redirected after successful form save.

        Parameters
        ----------
        model: a base model view
            Saved object
        is_created: boolean
            Whether new object was created or existing one was updated
                    (default is False)
        
        Returns
        -------
        string
            The pointed URL
        """
        return self.get_url("material.details_view", id=model.id_material)

    def _format_date_added_on(self, context, model, name):
        if model.added_on:
            return model.added_on.strftime("%d/%m/%Y %H:%M")

    def _html_link_material(self, context, model, name):
        material_url = f"{request.host_url}material/details/?id={model.id_material}"
        mater = Material.query.filter_by(id=model.id_material).first()
        return markupsafe.Markup(f"<a href={material_url}>{mater.reference}</a>")

    column_formatters = {
        "material": _html_link_material,
        "added_on": _format_date_added_on,
    }

    @expose("/new")
    def create_form(self):
        form = super(CommentsModelView, self).create_form()
        if request.args.get("id_material"):
            id_mat = request.args.get("id_material")
            mater = Material.query.filter_by(id=id_mat).first()
            form.material.data = mater
            form.material.render_kw = {"disabled": "disabled"}

        form.status.data = "en attente"
        form.status.render_kw = {"disabled": "disabled"}
        form.added_on.data = datetime.now()
        form.added_on.render_kw = {"disabled": "disabled"}
        return form

    def is_visible(self):
        return current_user.has_role("superadmin") or current_user.has_role("admin")

    def is_accessible(self):
        if current_user.is_anonymous:
            return False
        if current_user.has_role("superadmin") or current_user.has_role("admin"):
            self.can_export = True
            self.can_create = True
            self.can_delete = True
            self.can_edit = True
            self.can_view_details = True

        if current_user.has_role("enseignant"):
            self.can_export = False
            self.can_create = True
            self.can_delete = False
            self.can_edit = False
            self.can_view_details = False

        return True


class GetComments(BaseView):
    def is_visible(self):
        return False

    @expose("/")
    def get_comments_from_ids(self):
        l_cid = request.args.getlist("comments_ids")
        _comments = Comment.query.filter(Comment.id.in_(l_cid))
        _all_materials = Material.query.all()
        return self.render(
            "admin/comment.html", comments=_comments, materials=_all_materials
        )

    def is_accessible(self):
        return (
            current_user.is_active
            and current_user.is_authenticated
            and current_user.has_role("superadmin")
            or current_user.has_role("admin")
        )
