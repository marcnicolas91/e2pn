"""Places Database Model."""

from app import db
from sqlalchemy import ForeignKey, Table, Column, Integer
from .formation import Formation


# Table d'association (source unique de vérité pour le metadata)
places_reservations_table = Table(
    "placesreservations",
    db.metadata,
    Column("id", Integer, primary_key=True),          # ← primary_key=True
    Column("place_id", Integer, ForeignKey("place.id")),
    Column("reservation_id", Integer, ForeignKey("reservation.id")),
)


class PlacesReservations(db.Model):
    """Define PlacesReservations."""

    __table__ = places_reservations_table   # ← réutilise la Table, ne la recrée pas


class Place(db.Model):
    """Define a Place."""

    __tablename__ = "place"

    id = db.Column(db.Integer, primary_key=True)
    building = db.Column(db.String(10), nullable=False, default="Bat.100")
    room = db.Column(db.String(25), nullable=False, default="réserve")

    def __repr__(self):
        return f"<Place {self.id} - {self.building} - {self.room}>"

    def __str__(self):
        return f"{self.building} - {self.room}"


class Reservation(db.Model):
    """Define a Reservation."""

    __tablename__ = "reservation"

    id = db.Column(db.Integer, primary_key=True)
    start_date = db.Column(db.Date, nullable=False)
    end_date = db.Column(db.Date, nullable=False)
    formation = db.Column(db.Integer, db.ForeignKey(Formation.id), nullable=False)
    formations = db.relationship(Formation)

    places = db.relationship(
        "Place",
        secondary=places_reservations_table,
        backref=db.backref("reservations", lazy="dynamic"),
    )

    responsable = db.Column(db.String(30), nullable=False, default="")
    am = db.Column(db.Boolean, default=False)
    pm = db.Column(db.Boolean, default=False)

    def __str__(self):
        return f"Responsable : {self.responsable.upper()} -- {self.start_date.strftime('%d/%m/%y')} à {self.end_date.strftime('%d/%m/%y')}"