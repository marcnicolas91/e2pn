"""Owner Database Model."""


from app import db


# pylint: disable=too-few-public-methods
class Owner(db.Model):
    """Define a Owner."""

    __tablename__ = "Owner"
    id_owner = db.Column(db.Integer(), primary_key=True)
    name = db.Column(db.String(15))

    def __str__(self):
        return f"{self.name}"
