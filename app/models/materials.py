# -*- coding: utf-8 -*-
"""Material Database Model."""

from datetime import datetime


from app import db

from .brands import Brand
from .comments import Comment
from .owners import Owner
from .places_reservations import Place
from .types import TypeLOV

status_Enum = db.Enum(
    "fonctionnel", "inconnu", "défectueux", "défaillant", name="status"
)


# pylint: disable=too-few-public-methods
class Material(db.Model):
    """Define a Material with some searchable attributs.

    - Many to One relations:
      + Material <- 1..* ----- 1 -> Brand
      + Material <- 1..* ----- 1 -> Type
    - One to Many relations:
      + Material <- 1 ------1..* -> Repair
      + Material <- 1 ------1..* -> Comment
    - Many to Many relations (Association Object):
      + Material <- 1 --- 1..* - Stored - 1..* --- 1 -> Place
    """

    __tablename__ = "material"

    id = db.Column(db.Integer, primary_key=True)
    reference = db.Column(db.String(15), unique=True)
    type = db.Column(
        db.Integer, db.ForeignKey(TypeLOV.id_type), nullable=False, default=1
    )
    types = db.relationship(TypeLOV)
    test = db.Column(db.String(15), nullable=False, default="blabla")
    model = db.Column(db.String(15))
    status = db.Column(status_Enum, nullable=False, default="inconnu")

    id_brand = db.Column(
        db.Integer, db.ForeignKey(Brand.id_brand), nullable=False, default=""
    )
    brand = db.relationship(Brand)

    serial_id = db.Column(db.String(35), nullable=True)

    id_place = db.Column(
        db.Integer, db.ForeignKey(Place.id), nullable=True, default="1"
    )
    places = db.relationship(Place)

    id_owner = db.Column(
        db.Integer,
        db.ForeignKey(Owner.id_owner),
    )
    owner = db.relationship(Owner)

    inventory_date = db.Column(db.String(15))
    added_on = db.Column(db.DateTime, nullable=False, default=datetime.now)

    qrcode_path = db.Column(db.String(250), unique=True)

    characteristics  = db.Column(db.Text, nullable=True)
    image = db.Column(db.String(255), nullable=True)

    comments = db.relationship(Comment, backref="material")
    comment = db.Column(db.String(100), nullable=True)

    def __str__(self):
        return f"{self.reference}"
