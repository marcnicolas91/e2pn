"""Places Database Model."""

from app import db


class Place(db.Model):
    """Define a Place."""

    __tablename__ = "Place"

    id = db.Column(db.Integer, primary_key=True)
    building = db.Column(db.String(10), nullable=False, default="Bat.100")
    room = db.Column(db.String(25), nullable=False, default="réserve")

    id_reservation = db.Column(
        db.Integer,
        db.ForeignKey("Reservation.id", ondelete="CASCADE", onupdate="CASCADE"),
    )

    def __repr__(self):  # noqa: D105
        return f"<Place {self.id} - {self.building} - {self.room}>"

    def __str__(self):
        return f"{self.building} - {self.room}"
