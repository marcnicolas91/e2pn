"""Brand Database Model."""

from .formation import Formation
from .places import Place

from app import db


# pylint: disable=too-few-public-methods
class Reservation(db.Model):
    """Define a Reservation."""

    __tablename__ = "Reservation"

    id = db.Column(db.Integer, primary_key=True)
    start_date = db.Column(db.DateTime, nullable=False)
    end_date = db.Column(db.DateTime, nullable=False)

    formation = db.Column(db.Integer, db.ForeignKey(Formation.id), nullable=False)
    formations = db.relationship(Formation)

    places = db.relationship(Place)

    responsable = db.Column(db.String(30), nullable=False, default="")

    def __str__(self):
        return self.formation
