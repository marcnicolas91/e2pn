"""Places Database Model."""

from app import db
from sqlalchemy import ForeignKey
from .formation import Formation


class PlacesReservations(db.Model):
    """Define PlacesReservations."""

    __tablename__ = "PlacesReservations"

    id = db.Column(db.Integer, primary_key=True)
    place_id = db.Column("place_id", ForeignKey("Place.id"), primary_key=True)
    reservation_id = db.Column(
        "reservation_id", ForeignKey("Reservation.id"), primary_key=True
    )


class Place(db.Model):
    """Define a Place."""

    __tablename__ = "Place"

    id = db.Column(db.Integer, primary_key=True)
    building = db.Column(db.String(10), nullable=False, default="Bat.100")
    room = db.Column(db.String(25), nullable=False, default="réserve")

    def __repr__(self):  # noqa: D105
        return f"<Place {self.id} - {self.building} - {self.room}>"

    def __str__(self):
        return f"{self.building} - {self.room}"


# pylint: disable=too-few-public-methods
class Reservation(db.Model):
    """Define a Reservation."""

    __tablename__ = "Reservation"

    id = db.Column(db.Integer, primary_key=True)
    start_date = db.Column(db.DateTime, nullable=False)
    end_date = db.Column(db.DateTime, nullable=False)
    formation = db.Column(db.Integer, db.ForeignKey(Formation.id), nullable=False)
    formations = db.relationship(Formation)

    places = db.relationship(
        "Place",
        secondary="PlacesReservations",
        backref=db.backref("reservations", lazy="dynamic"),
    )

    responsable = db.Column(db.String(30), nullable=False, default="")

    am = db.Column(db.Boolean, default=False)
    pm = db.Column(db.Boolean, default=False)

    def __str__(self):
        return f"Responsable : {self.responsable.upper()} -- {self.start_date.strftime('%d/%m/%y')} à {self.end_date.strftime('%d/%m/%y')}"
