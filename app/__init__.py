# -*- coding: utf-8 -*-
"""Material Application Factory."""

import logging
import os
from logging.handlers import SMTPHandler, RotatingFileHandler

from flask import Flask
from flask_bootstrap import Bootstrap
from flask_login import LoginManager
from flask_mail import Mail
from flask_migrate import Migrate
from flask_sqlalchemy import SQLAlchemy
from flask_admin import Admin
from flask_admin.menu import MenuLink

from flask_wtf.csrf import CSRFProtect

from config import config

# Globally accessible libraries
db = SQLAlchemy()  # pylint: disable=invalid-name
migrate = Migrate()  # pylint: disable=invalid-name

login = LoginManager()  # pylint: disable=invalid-name
# The name of the view to redirect to when the user needs to log in
login.login_view = "auth.login"

bootstrap = Bootstrap()  # pylint: disable=invalid-name
mail = Mail()  # pylint: disable=invalid-name

admin = Admin(base_template="e2pn_layout.html", template_mode="bootstrap3")


def create_app(config_name) -> Flask:
    """Create an application instance to run.

    :return: a Flask object
    """
    app = Flask(
        __name__,
        instance_relative_config=False,
        static_folder=os.path.abspath(os.path.dirname(__file__)) + "/assets/",
        static_url_path="/static",
    )

    app.config.from_object(config[config_name])
    config[config_name].init_app(app)

    app.config["SECURITY_PASSWORD_SALT"] = "AZERTYSDFRT"
    app.config["SECURITY_LOGIN_USER_TEMPLATE"] = "auth/login.html"
    # Configuration pour ignorer les champs non utilisés  dans le User modèle
    app.config["SECURITY_CONFIRMABLE"] = False
    app.config["SECURITY_TRACKABLE"] = False
    app.config["SECURITY_TWO_FACTOR"] = False
    app.config["SECURITY_UNIFIED_SIGNIN"] = False
    app.config["SECURITY_WEBAUTHN"] = False
    app.config["SECURITY_USERNAME_ENABLE"] = True

    if not app.config["SQLALCHEMY_DATABASE_URI"]:
        raise ValueError("No SQLALCHEMY_DATABASE_URI set.")

    # Initialize Plugins
    db.init_app(app)
    migrate.init_app(app, db)
    csrf = CSRFProtect()
    csrf.init_app(app)
    login.init_app(app)
    bootstrap.init_app(app)
    mail.init_app(app)

    # Customized admin views
    # pylint: disable=import-outside-toplevel
    from app.models import (
        Brand,
        Comment,
        Owner,
        Material,
        Place,
        TypeLOV,
        Type,
        User,
        Reservation,
        Formation,
    )
    from app.views import (
        BrandView,
        CommentsView,
        DetailsCommentView,
        MaterialsAdminIndexView,
        MaterialView,
        OwnerView,
        PlaceView,
        TypeLOVView,
        TypeModelView,
        UserAdmin,
        ReservationView,
        FormationView,
    )

    admin.name = "E2PN - " + app.config["VERSION"]
    admin.init_app(app, index_view=MaterialsAdminIndexView(name="Accueil"), url="/")

    # Add administrative views to Flask-Admin
    admin.add_view(MaterialView(Material, db.session, name="Matériel"))
    admin.add_view(DetailsCommentView(Comment, db.session, name="Commentaires"))
    admin.add_view(ReservationView(Reservation, db.session, name="Réservations"))
    # Add Category "Autres" in menu
    admin.add_view(
        FormationView(Formation, db.session, name="Formation", category="Autres")
    )
    admin.add_view(PlaceView(Place, db.session, name="Lieux", category="Autres"))
    admin.add_view(BrandView(Brand, db.session, name="Marque", category="Autres"))
    admin.add_view(OwnerView(Owner, db.session, name="Propriétaire", category="Autres"))
    admin.add_view(TypeLOVView(TypeLOV, db.session, name="Type", category="Autres"))
    admin.add_view(
        TypeModelView(Type, db.session, name="Type Original", category="Autres")
    )
    admin.add_view(UserAdmin(User, db.session, name="Utilisateurs", category="Autres"))

    admin.add_view(CommentsView("CommentsView", url="/get_new_comments"))

    # Add administrative links Menus to Flask-Admin
    admin.add_link(
        MenuLink(
            name="Plateforme E2PN",
            url="https://www.ijclab.in2p3.fr/enseignement/plateforme-e2pn/",
            category="Liens",
            target="_blank",
        )
    )
    admin.add_link(
        MenuLink(
            name="Documentation",
            url="https://web-ijclab.pages.in2p3.fr/e2pn",
            category="Liens",
            target="_blank",
        )
    )
    admin.add_link(
        MenuLink(
            name="Box.in2p3.fr",
            url="https://box.in2p3.fr/s/GJtCABMGmzpK95o",
            category="Liens",
            target="_blank",
        )
    )

    # Register Blueprints
    # pylint: disable=import-outside-toplevel
    from app.errors import errors_bp

    app.register_blueprint(errors_bp)

    # pylint: disable=import-outside-toplevel
    from app.auth import auth_bp

    app.register_blueprint(auth_bp, url_prefix="/auth")

    # pylint: disable=import-outside-toplevel
    from app.main import main_bp

    app.register_blueprint(main_bp)

    # pylint: disable=no-member
    if not app.debug and not app.testing:
        if app.config["MAIL_SERVER"]:
            auth = None
            if app.config["MAIL_USERNAME"] or app.config["MAIL_PASSWORD"]:
                auth = (app.config["MAIL_USERNAME"], app.config["MAIL_PASSWORD"])
            secure = None
            if app.config["MAIL_USE_TLS"]:
                secure = ("",)
            mail_handler = SMTPHandler(
                mailhost=(app.config["MAIL_SERVER"], app.config["MAIL_PORT"]),
                fromaddr="no-reply@" + app.config["MAIL_SERVER"],
                toaddrs=app.config["ADMINS"],
                subject="E2PN Materials Failure",
                credentials=auth,
                secure=secure,
            )
            mail_handler.setLevel(logging.ERROR)
            app.logger.addHandler(mail_handler)

        if not os.path.exists("logs"):
            os.mkdir("logs")
        file_handler = RotatingFileHandler(
            "logs/materials.log", maxBytes=10240, backupCount=10
        )
        file_handler.setFormatter(
            logging.Formatter(
                "%(asctime)s %(levelname)s: %(message)s [in %(pathname)s:%(lineno)d]"
            )
        )
        file_handler.setLevel(logging.INFO)
        app.logger.addHandler(file_handler)
        app.logger.setLevel(logging.INFO)
        app.logger.info("E2PN Materials startup")

    return app


# Bottom import is a workaround to circular imports, a common problem with Flask applications.
# The model module needs to import the app variable defined in this script, so putting one
# of the reciprocal imports at the bottom avoids the error that results from the mutual
# references between these two files.
# pylint: disable=wrong-import-position
from app import models  # noqa: E402, F401
