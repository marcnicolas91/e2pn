# -*- coding: utf-8 -*-
"""Material main forms."""

from flask import request
from flask_wtf import FlaskForm
from wtforms import StringField, IntegerField, SubmitField, TextAreaField, SelectField
from wtforms.validators import DataRequired, Length, URL


STATUS_CHOICES = [
    ("fonctionel", "Fonctionnel"),
    ("partiel", "Partiellement Fonctionnel"),
    ("hs", "Hors-service"),
    ("absent", "Absent"),
    ("reparation", "En réparation"),
]


class MaterialForm(FlaskForm):
    """Create a new Material form."""

    id = StringField(
        'Id',
        validators=[DataRequired(), Length(min=1, max=40)])
    nomenclature = IntegerField('Nomenclature')
    description = TextAreaField(
        'Description',
        validators=[DataRequired(), Length(min=1, max=250)])
    documentation = StringField(
        'Documentation',
        validators=[URL(), Length(min=0, max=100)])
    localisation = StringField(
        'Localisation',
        validators=[DataRequired(), Length(min=1, max=50)])
    picture = StringField(
        'Photo',
        validators=[URL()])
    manager = StringField(
        'Manager(s)',
        validators=[DataRequired(), Length(min=1, max=30)])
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
