# -*- coding: utf-8 -*-

import os
import uuid
from datetime import datetime

import pyqrcode
from flask import current_app, redirect, request, send_file, url_for
from flask_admin import AdminIndexView, BaseView, expose
from flask_admin.contrib.sqla import ModelView
from flask_admin.contrib.sqla.filters import BaseSQLAFilter
from flask_login import current_user
from flask_security import hash_password
from jinja2.utils import markupsafe
from reportlab.lib.pagesizes import A4
from reportlab.pdfgen import canvas
from wtforms import validators
from wtforms.validators import Regexp

from app import db
from app.models import Brand, Comment, Material, Owner, Place, TypeLOV, UserModel
from config import Config

import app.utils

basedir = os.path.abspath(os.path.dirname(__file__))
assets_filepath = os.path.join(basedir, "assets/")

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


class TypeView(db.Model):
    """Define TypeView model to get specification from the sql view TypeView."""

    __tablename__ = "Type_view"

    id_type = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(20))
    subtype_of = db.Column(db.Integer)
    specification = db.Column(db.String, name="specification")

    def __str__(self):
        return self.specification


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
        "types",
        "reference",
        "brand",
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
        ("types", "types.specification"),
        "reference",
        ("brand", "brand.name"),
        "model",
        "status",
        ("places", "places.room"),
        ("owner", "owner.name"),
        "inventory_date",
        "serial_id",
        ("comments", "comments.comment_txt"),
    ]

    column_labels = {
        "types": "Type",
        "reference": "Référence",
        "brand": "Marque",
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

    form_columns = (
        "types",
        "reference",
        "brand",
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

    form_args = {
        'status': {'validators': [validators.DataRequired()]},
        'reference': {'validators': [validators.DataRequired()]}
    }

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

            if _material.reference is None:
                _material.reference = app.utils.build_reference(_material.types)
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
