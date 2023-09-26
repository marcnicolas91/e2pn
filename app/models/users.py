"""User Database Model."""

from flask_admin.contrib.sqla import ModelView
from flask_login import current_user
from flask_security.models import fsqla
from wtforms import validators
from wtforms.validators import Regexp

from app import db


class User(fsqla.FsUserMixin, db.Model):
    """Define a User with its password management.

    The mixin class 'FsUserMixin' is provided by Flask-Security-Too; it gives
    some generic implementations that are appropriate for our user model class.
    """

    __tablename__: str = "user"

    roles = db.relationship(
        "Role", secondary="roles_users", backref=db.backref("user", lazy="dynamic")
    )

    def __repr__(self):  # noqa: D105
        return f"<User {self.username}>"

    def __str__(self):
        return self.username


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
        _user = User.query.filter_by(username=form.username.data).first()
        if _user.fs_uniquifier is None:
            _user.fs_uniquifier = uuid.uuid4().hex
        _user.password = hash_password(form.password.data)
        _user.active = True
        return super().on_model_change(form, model, is_created)
