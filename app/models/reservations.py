"""Brand Database Model."""

from flask_admin.contrib.sqla import ModelView
from flask_login import current_user
from datetime import date
from flask_admin import expose
from .formation import Formation


from app import db


# pylint: disable=too-few-public-methods
class Reservation(db.Model):
    """Define a Reservation.
    """

    __tablename__ = "Reservation"

    id = db.Column(db.Integer, primary_key=True)
    start_date = db.Column(db.DateTime, nullable=False)
    end_date = db.Column(db.DateTime, nullable=False)

    formation = db.Column(
         db.Integer, db.ForeignKey(Formation.id), nullable=False
    )
    formations = db.relationship(Formation)

    responsable = db.Column(db.String(30), nullable=False, default="")

    def __str__(self):
        return self.formation


class ReservationView(ModelView):
    """Customized Brand View"""

    create_template = "admin/room_booking.html"

    @expose("/new")
    def create_form(self):
        form = super(ReservationView, self).create_form()
        print(form.start_date)
        print(form.responsable)
        print(form.formations)
        return form

    def is_accessible(self):
        return (
            current_user.is_active
            and current_user.is_authenticated
            and current_user.has_role("superadmin")
            or current_user.has_role("admin")
        )
