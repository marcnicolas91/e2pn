# -*- coding: utf-8 -*-
"""Material authentication routes."""

from flask import render_template, flash, redirect, url_for, request
from flask_login import current_user, login_user, logout_user
from werkzeug.urls import url_parse

from app import db
from app.auth import auth_bp
from app.auth.email import send_password_reset_email
from app.auth.forms import LoginForm, RegistrationForm, \
    ResetPasswordRequestForm, ResetPasswordForm
from app.models import User
from app.main import main_bp
from datetime import datetime


@auth_bp.route('/login', methods=['GET', 'POST'])
def login():
    """Manage the log in function."""
    if current_user.is_authenticated:
        user = User.query.filter_by(username=str(current_user)).first()
        login_date = datetime.now()
        if user.last_login:
            user.previous_login = user.last_login
            db.session.commit()
        user.last_login = login_date
        db.session.commit()

        return redirect(url_for('main.index'))
    form = LoginForm()
    if form.validate_on_submit():
        user = User.query.filter_by(username=form.username.data).first()
        if user is None or not user.check_password(form.password.data):
            flash('Invalid username or password')
            return redirect(url_for('auth.login'))
        login_user(user, remember=form.remember_me.data)
        next_page = request.args.get('next')
        if not next_page or url_parse(next_page).netloc != '':
            next_page = url_for('main.index')
        return redirect(next_page)
    return redirect(url_for('security.login', next=request.url))


@auth_bp.route('/logout')
def logout():
    """Manage the log out function."""
    logout_user()
    return redirect(url_for('auth.login'))
