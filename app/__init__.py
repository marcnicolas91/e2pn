# -*- coding: utf-8 -*-
"""Material Application Factory."""

import logging
import os
from logging.handlers import SMTPHandler, RotatingFileHandler

from flask import Flask
from flask_bootstrap import Bootstrap
from flask_login import LoginManager
from flask_mail import Mail
from flask_sqlalchemy import SQLAlchemy
from flask_admin import Admin
from flask_admin.menu import MenuLink
from flask_wtf.csrf import CSRFProtect
from flask_migrate import Migrate

from config import config

# Globally accessible libraries
db = SQLAlchemy()  # pylint: disable=invalid-name
login = LoginManager()  # pylint: disable=invalid-name
login.login_view = "auth.login"

bootstrap = Bootstrap()  # pylint: disable=invalid-name
mail = Mail()  # pylint: disable=invalid-name

def create_app(config_name) -> Flask:
    """Create an application instance to run.

    :return: a Flask object
    """
    current_dir = os.path.dirname(__file__)

    app = Flask(
        __name__,
        instance_relative_config=False,
        template_folder=os.path.join(current_dir, "templates"),
        static_folder=os.path.abspath(os.path.dirname(__file__)) + "/assets/",
        static_url_path="/static",
    )

    app.config.from_object(config[config_name])
    config[config_name].init_app(app)

    app.config["SECURITY_PASSWORD_SALT"] = "AZERTYSDFRT"
    app.config["SECURITY_LOGIN_USER_TEMPLATE"] = "auth/login.html"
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
    login.init_app(app)
    bootstrap.init_app(app)
    mail.init_app(app)

    # Initialise Flask-Migrate APRES db.init_app
    migrate = Migrate(app, db)

    csrf = CSRFProtect()
    csrf.init_app(app)

    # Importe les modèles AVANT de les utiliser dans Flask-Admin ou Flask-Security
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
        Role,
    )

    @app.context_processor
    def inject_functions():
        def get_formation():
            return Formation.query.all()

        return dict(get_formation=get_formation)
    
    # Importe les vues Flask-Admin AVANT de les utiliser
    from app.views import (
        BrandView,
        CommentsView,
        DetailsCommentView,
        MaterialsAdminIndexView,  # Importé ici
        MaterialView,
        OwnerView,
        PlaceView,
        TypeLOVView,
        TypeModelView,
        UserAdmin,
        ReservationView,
        FormationView,
    )

    # Initialise Flask-Security-Too
    from flask_security import Security
    from flask_security.datastore import SQLAlchemyUserDatastore
    user_datastore = SQLAlchemyUserDatastore(db, User, Role)
    security = Security(app, user_datastore)

    # Initialise Flask-Admin avec une NOUVELLE instance pour chaque application
    if not hasattr(app, 'admin_initialized'):
        admin = Admin(
            # name="E2PN",
            # template_mode="bootstrap4"
    )  # Crée une nouvelle instance Admin pour cette application
        admin.init_app(
            app,
            index_view=MaterialsAdminIndexView(name="Accueil"),  # Maintenant importé !
            url="/",
        )
        admin.name = "E2PN - " + app.config["VERSION"]

        # Ajoute les vues Flask-Admin avec des endpoints uniques
        admin.add_view(MaterialView(Material, db.session, name="Matériel", endpoint="material"))
        admin.add_view(DetailsCommentView(Comment, db.session, name="Commentaires", endpoint="comments"))
        admin.add_view(ReservationView(Reservation, db.session, name="Réservations", endpoint="reservations"))
        admin.add_view(FormationView(Formation, db.session, name="Formation", category="Autres", endpoint="formation"))
        admin.add_view(PlaceView(Place, db.session, name="Lieux", category="Autres", endpoint="places"))
        admin.add_view(BrandView(Brand, db.session, name="Marque", category="Autres", endpoint="brands"))
        admin.add_view(OwnerView(Owner, db.session, name="Propriétaire", category="Autres", endpoint="owners"))
        admin.add_view(TypeLOVView(TypeLOV, db.session, name="Type", category="Autres", endpoint="types"))
        admin.add_view(TypeModelView(Type, db.session, name="Type Original", category="Autres", endpoint="type_model"))
        admin.add_view(UserAdmin(User, db.session, name="Utilisateurs", category="Autres", endpoint="users"))

        admin.add_view(CommentsView("CommentsView", url="/get_new_comments"))

        # Ajoute les liens du menu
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

        # Marque l'application comme initialisée
        app.admin_initialized = True

    # Register Blueprints
    from app.errors import errors_bp
    app.register_blueprint(errors_bp)

    from app.auth import auth_bp
    app.register_blueprint(auth_bp, url_prefix="/auth")

    from app.main import main_bp
    app.register_blueprint(main_bp)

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