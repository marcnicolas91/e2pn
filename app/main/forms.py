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

STATUS_CHOICES = [
    ("fonctionnel", "fonctionnel"),
    ("inconnu", "inconnu"),
    ("défectueux", "défectueux"),
    ("défaillant", "défaillant")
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
    status = SelectField(
        'Status',
        choices=STATUS_CHOICES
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
