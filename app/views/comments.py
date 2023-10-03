"""Comments view Database Model."""

from datetime import datetime

from flask import request
from flask_admin import BaseView, expose
from flask_admin.contrib.sqla import ModelView
from flask_login import current_user
from jinja2.utils import markupsafe
from wtforms import validators

from app.models import Comment, Material


class DetailsCommentView(ModelView):
    """Display a comment with all details."""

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
        form = super(DetailsCommentView, self).create_form()
    def create_form(self, obj=None):
        form = super().create_form()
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


class CommentsView(BaseView):
    def is_visible(self):
        return False

    """The view to display comments attached to a Material list."""
    @expose("/")
    def get_comments_from_ids(self):
        """Display comments attached to a Material list."""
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
