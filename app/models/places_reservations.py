"""Places Database Model."""

from app import db
from sqlalchemy import Column, ForeignKey, Table
from .formation import Formation


places_reservations = Table(
    "places_reservations",
    db.metadata,
    Column("place_id", ForeignKey("Place.id"), primary_key=True),
    Column("reservation_id", ForeignKey("Reservation.id"), primary_key=True),
)


class Place(db.Model):
    """Define a Place."""

    __tablename__ = "Place"

    id = db.Column(db.Integer, primary_key=True)
    building = db.Column(db.String(10), nullable=False, default="Bat.100")
    room = db.Column(db.String(25), nullable=False, default="réserve")

    reservation = db.relationship(
        "Reservation", secondary=places_reservations, back_populates="places"
    )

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
        "Place", secondary=places_reservations, back_populates="reservation"
    )

    responsable = db.Column(db.String(30), nullable=False, default="")

    def __str__(self):
        return self.formation
