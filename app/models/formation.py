"""Formation Database Model."""
from app import db


# pylint: disable=too-few-public-methods
class Formation(db.Model):
    """Define a Formation."""

    __tablename__ = "formation"

    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(50), nullable=False, default="")
    responsable = db.Column(db.String(30), nullable=False, default="")
    status = db.Column(db.String(30), default="")
    level = db.Column(db.String(50), default="")
    color = db.Column(db.String(255), default="")

    def __str__(self):
        return self.name
