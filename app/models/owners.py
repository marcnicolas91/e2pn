"""Owner Database Model."""

from flask_admin.contrib.sqla import ModelView
from flask_login import current_user

from app import db


class Owner(db.Model):
    """Define a Owner."""

    __tablename__ = "Owner"
    id_owner = db.Column(db.Integer(), primary_key=True)
    name = db.Column(db.String(15))

    def __str__(self):
        return self.name
