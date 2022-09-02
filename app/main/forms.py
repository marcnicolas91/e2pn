# -*- coding: utf-8 -*-
"""Material main forms."""

from flask import request
from flask_wtf import FlaskForm
from wtforms import StringField, IntegerField, SubmitField, TextAreaField, SelectField
from wtforms.validators import DataRequired, Length, URL

TYPE_CHOICES = [
    ("1",  ""),
    ("2",  "Alimentation"),
    ("3",  "Amplificator"),
    ("4",  "Timing"),
    ("6",  "Alimentation HT G"),
    ("7",  "Alimentation HT J"),
    ("9",  "Amplificator Delay Line"),
    ("10", "Amplificator Spectro"),
    ("11", "Amplificator Quad"),
    ("13", "Timing Filters"),
    ("14", "Timing Amp"),
    ("15", "Timing SCA")
]

BRAND_CHOICES = [
    ("1", "ORTEC"),
    ("2", "SCHLUM B"),
    ("3", "SAIP"),
    ("4", "CAEN"),
    ("5", "HARSHAW"),
    ("6", "CRC"),
    ("7", "CAMBERRA"),
    ("8", "EG&G"),
    ("9", "LPNHE"),
    ("10", "LECROY"),
    ("11", "BOITIER"),
    ("12", "LRS"),
    ("13", "CAMAC"),
    ("14", "CERN"),
    ("15", "IPN"),
    ("16", "BERER"),
    ("17", "SIN"),
    ("18", "SEP"),
    ("19", "INEL"),
    ("20", "PHILIPS"),
    ("21", "SEN"),
    ("22", "IPN-SEN"),
    ("23", "TEKTRONIX")
]

STATUS_CHOICES = [
    ("fonctionnel", "fonctionnel"),
    ("inconnu", "inconnu"),
    ("défectueux", "défectueux"),
    ("défaillant", "défaillant")
]

BUILDING_CHOICES = [
    ("Bat.100", "Batiment 100"),
    ("Bat.200", "Batiment 200"),
    ("Université", "Université")
]

ROOM_CHOICES = [
    ("réserve", "réserve"),
    ("réparation", "réparation"),
    ("salle de manip 1", "salle de manip 1"),
    ("salle de manip 2", "salle de manip 2")
]


class MaterialForm(FlaskForm):
    """Create a new Material form."""

    reference = StringField(
        "Reference",
        validators=[DataRequired()]
    )
    type = SelectField(
         'Type',
         [DataRequired()],
         choices=TYPE_CHOICES
     )
    brand = SelectField(
        'Brand',
        [DataRequired()],
        choices=BRAND_CHOICES
    )
    status = SelectField(
        'Status',
        choices=STATUS_CHOICES
    )

    building = SelectField(
        'Building',
        choices=BUILDING_CHOICES
    )
    room = SelectField(
        'Room',
        choices=ROOM_CHOICES
    )

    submit = SubmitField('Submit')


class SearchForm(FlaskForm):
    """Create a search form."""

    q = StringField('Search', validators=[DataRequired()])

    def __init__(self, *args, **kwargs):  # noqa: D107
        if 'formdata' not in kwargs:
            kwargs['formdata'] = request.args
        if 'csrf_enabled' not in kwargs:
            kwargs['csrf_enabled'] = False
        super().__init__(*args, **kwargs)
