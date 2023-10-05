"""Brand Database Model."""

from flask_admin.contrib.sqla import ModelView
from flask_login import current_user
from datetime import date


from app import db


# pylint: disable=too-few-public-methods
class Formation(db.Model):
    """Define a Formation.
    """

    __tablename__ = "Formation"

    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(50), nullable=False, default="")
    responsable = db.Column(db.String(30), nullable=False, default="")
    status = db.Column(db.String(30), default="")
    level = db.Column(db.String(50), default="")

    def __str__(self):
        return self.name


class FormationView(ModelView):
    """Customized Formation View"""

    def is_accessible(self):
        return (
            current_user.is_active
            and current_user.is_authenticated
            and current_user.has_role("superadmin")
            or current_user.has_role("admin")
        )
