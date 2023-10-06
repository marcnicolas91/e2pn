"""Brand Database Model."""

from app import db


# pylint: disable=too-few-public-methods
class Brand(db.Model):
    """Define a Brand.

    Each Material is sold by a Brand and a Brand builds many Materials.
    'Material.id_brand' is the foreign key of the relationship between Material
    and Brand.
    """

    __tablename__ = "Brand"

    id_brand = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(20), nullable=False, default="")

    def __str__(self):
        return f"{self.name}"
