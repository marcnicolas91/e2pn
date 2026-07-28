# -*- coding: utf-8 -*-
""" E2PN Material views."""
from flask_admin.form import FileUploadField
import os

from flask import current_app, redirect, request, send_file, url_for
from flask_admin import AdminIndexView
from flask_admin.actions import action
from flask_admin.contrib.sqla import ModelView
from flask_admin.contrib.sqla.filters import BaseSQLAFilter
from flask_login import current_user
from jinja2.utils import markupsafe
from reportlab.lib.pagesizes import A4
from reportlab.pdfgen import canvas
from wtforms import validators

from app import db
from app.models import (
    Brand,
    Comment,
    Owner,
    Material,
    Place,
    TypeLOV,
)

import app.utils


# TODO: À définir dans `config/Config()` en récupérant le contexte de l'application
# cf #70 (https://gitlab.in2p3.fr/Web-IJCLab/e2pn/-/issues/70)
ITEMS_PER_PAGE = 1000

NB_QRCODES_PER_PAGE = 14
NB_QRCODE_PER_LINE = 2

views_dir = os.path.dirname(__file__)
base_dir = os.path.abspath(os.path.dirname(views_dir))
assets_dirpath = os.path.join(base_dir, "assets/")

images_dirpath = os.path.join(assets_dirpath, "image/materials/")
if not os.path.exists(images_dirpath):
    os.makedirs(images_dirpath)

# pylint: disable=missing-class-docstring
class FilterStatusNotDefaillant(BaseSQLAFilter):
    def apply(self, query, value, alias=None):
        if value != "0":
            return query.filter(self.column == "défaillant")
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


class MaterialView(ModelView):
    """Display a detailed material."""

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
        "image",
        "characteristics",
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
        "characteristics": "Caractéristiques",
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
        "image",
        "characteristics"
    )
    form_excluded_columns = ("added_on",)

    form_args = {"status": {"validators": [validators.DataRequired()]}}

    form_extra_fields = {
        "image": FileUploadField(
        "Image",
        base_path=images_dirpath,
        relative_path="",
        allow_overwrite=True,
        )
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

    def _list_thumbnail(self, context, model, name):
        if not model.qrcode_path:
            return markupsafe.Markup("<p>&#8709;</p>")
        file_url = url_for("static", filename=model.qrcode_path)
        return markupsafe.Markup(
            f'<a href="{file_url}" target="_blank"><p>&#10004 </p<a>'
        )

    def _image_thumbnail(self, context, model, name):
      if not model.image:
        return markupsafe.Markup("<p>∅</p>")

      file_url = url_for(
        "static",
        filename=model.image
      )

      return markupsafe.Markup(
        f'<img src="{file_url}" width="100">'
      )

    def _html_link_reference(self, context, model, name):
        material_url = f"{request.host_url}material/details/?id={model.id}"
        if material_url:
            return markupsafe.Markup(f"<a href={material_url}>{model.reference}</a>")
        return None

    def _show_last_comment(self, context, model, name):
        if model.comments:
            return markupsafe.Markup(f"{model.comments[-1].comment_txt}")
        return None

    column_formatters = {
        "qrcode_path": _list_thumbnail,
        "image": _image_thumbnail,
        "reference": _html_link_reference,
        "comments": _show_last_comment,
    }

    # pylint: disable=redefined-builtin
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

    # pylint: disable=invalid-name, too-many-locals
    @action("export_qrcode", "Export QR Code")
    def action_export_qrcode(self, ids):
        """Export an array of QRCode as PDF file.

        x for horizontal positions
        y for vertical positions
        """

        file_n = assets_dirpath + "qrcode.pdf"
        poster = canvas.Canvas(file_n, pagesize=A4)
        y_inter = 115
        y_dep = 85
        x_dep = 100

        x_positions = [
            x_dep,
            x_dep + ((A4[0] / 2) - 20),
        ]
        y_positions = [
            A4[1] - y_dep,  # A4[1] - 120,
            A4[1] - (y_dep + y_inter),  # A4[1] - 235,
            A4[1] - (y_dep + 2 * y_inter),  # A4[1] - 345,
            A4[1] - (y_dep + 3 * y_inter),  # A4[1] - 455,
            A4[1] - (y_dep + 4 * y_inter),  # A4[1] - 565,
            A4[1] - (y_dep + 5 * y_inter),  # A4[1] - 675,
            A4[1] - (y_dep + 6 * y_inter),  # A4[1] - 785
        ]
        nb_pages = int(len(ids) / NB_QRCODES_PER_PAGE) + 1
        tab_ids = []
        for i in range(nb_pages):
            tab_ids.append([])
            for _ in range(NB_QRCODES_PER_PAGE):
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
                x = x_positions[num_line]
                y = y_positions[num_col]
                poster.drawString(x - 20, y - 15, _material.reference)
                filename_qrcodes = os.path.abspath(
                    current_app.root_path + "/assets/" + _material.qrcode_path
                )
                filename_logo = os.path.abspath(
                    current_app.root_path + "/assets/image/e2pn_logo_qrcodes.png"
                )

                poster.drawImage(filename_logo, x - 35, y, width=35, height=35)
                poster.drawImage(filename_qrcodes, x, y)

            poster.showPage()
        poster.save()
        qrcodes_filename = (
            "qrcodes_from_" + str(ids[0]) + "_to_" + str(ids[-1]) + ".pdf"
        )
        return send_file(file_n, as_attachment=True, download_name=qrcodes_filename)

    @action(
        "moving",
        "Moving material",
        "Are you sure you want to move selected material(s)?",
    )
    def action_move(self, ids):  # pylint: disable=missing-function-docstring
        _places = db.session.query(Place).all()  # pylint:disable=no-member
        return self.render("admin/material_move.html", places=_places, ids=ids)

    # pylint:disable=no-member, missing-function-docstring
    @action("generate_qrcode", "Generate Qrcode")
    def action_generate_qrcode(self, ids):
        # En attendant de pouvoir afficher tous les Material sur la meme page
        # on génère tous les QRCodes quelle que soit la sélection cochée
        ids = db.session.query(Material.id).all()
        for _id in ids:
            id_number = str(_id[0])
            filename_qrcode = app.utils.create_one_qrcode(id_number)
            _material = Material.query.filter_by(id=id_number).first()
            _material.qrcode_path = filename_qrcode
            db.session.commit()

    # pylint:disable=no-member
    def on_model_change(self, form, model, is_created):
     if hasattr(form.image.data, "filename") and form.image.data.filename:
        file = form.image.data
        print(file.filename)
        model.image = f"image/materials/{file.filename}"

     return super().on_model_change(form, model, is_created)


    def after_model_change(self, form, model, is_created):
        if is_created:
            _id = db.session.query(Material.id).order_by(Material.id.desc()).first()
            id_number = str(_id[0])
            filename_qrcode = app.utils.create_one_qrcode(id_number)
            _material = Material.query.filter_by(id=id_number).first()
            _material.qrcode_path = filename_qrcode

            if _material.reference is None:
                _material.reference = app.utils.build_reference(_material.types)
            db.session.commit()

