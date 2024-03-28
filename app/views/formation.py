"""Formation view Database Model."""

from flask_admin.contrib.sqla import ModelView
from flask_login import current_user
from app.models import Formation
import random


def color_random():
    color = random.randrange(0, 2**24)
    # Converting that number from base-10 (decimal) to base-16 (hexadecimal)
    hex_color = hex(color)
    std_color = "#" + hex_color[2:]
    return std_color


class FormationView(ModelView):
    """Customized Formation View"""

    can_view_details = True

    column_list = [
        "name",
        "responsable",
        "status",
        "level",
    ]
    column_details_list = column_list

    column_labels = {
        "name": "Nom",
        "status": "Statut",
        "level": "Niveau",
    }

    form_columns = (
        "name",
        "responsable",
        "status",
        "level",
    )

    def is_accessible(self):
        return (
            current_user.is_active
            and current_user.is_authenticated
            and current_user.has_role("superadmin")
            or current_user.has_role("admin")
        )

    def on_model_change(self, form, model, is_created):
        _formation = Formation.query.filter_by(name=form.name.data).first()
        if _formation.color is None or _formation.color == "":
            _color = color_random()
            _formation.color = _color
        return super().on_model_change(form, model, is_created)
