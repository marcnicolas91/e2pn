# -*- coding: utf-8 -*-
"""Material Authorization/Registration forms."""

from flask_wtf import FlaskForm
from wtforms import StringField, PasswordField, BooleanField, SubmitField
from wtforms.validators import ValidationError, DataRequired, Email, EqualTo

from app.models import User


class LoginForm(FlaskForm):
    """Create the form to log in."""

    username = StringField('Username', validators=[DataRequired()])
    password = PasswordField('Password', validators=[DataRequired()])
    remember_me = BooleanField('Remember Me')
    submit = SubmitField('Sign In')


class RegistrationForm(FlaskForm):
    """The Registration form.

    For the email field we have added a second validator after DataRequired, called Email.
    This is a stock validator that comes with WTForms that will ensure that this field
    matches the structure of an email address.

    When one add any methods that match the pattern validate_<field_name>,
    WTForms takes those as custom validators and invokes them in addition
    to the stock validators.
    See https://wtforms.readthedocs.io/en/latest/forms.html#in-line-validators
    """

    username = StringField('Username', validators=[DataRequired()])
    email = StringField('Email', validators=[DataRequired(), Email()])
    password = PasswordField('Password', validators=[DataRequired()])
    password2 = PasswordField(
        'Repeat Password', validators=[DataRequired(), EqualTo('password')])
    submit = SubmitField('Register')

    # pylint: disable=no-self-use
    def validate_username(self, username):
        """Check if the username isn't already used."""
        user = User.query.filter_by(username=username.data).first()
        if user is not None:
            raise ValidationError('Please use a different username.')

    # pylint: disable=no-self-use
    def validate_email(self, email):
        """Check if the mail isn't already used."""
        user = User.query.filter_by(email=email.data).first()
        if user is not None:
            raise ValidationError('Please use a different email address.')


class ResetPasswordRequestForm(FlaskForm):
    """Create the form to ask a reset password."""

    email = StringField('Email', validators=[DataRequired(), Email()])
    submit = SubmitField('Request Password Reset')


class ResetPasswordForm(FlaskForm):
    """Create the form to reset password."""

    password = PasswordField(
        'Password',
        validators=[DataRequired()]
    )
    password2 = PasswordField(
        'Repeat Password',
        validators=[DataRequired(), EqualTo('password')]
    )
    submit = SubmitField('Request Password Reset')
