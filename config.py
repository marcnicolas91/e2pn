# -*- coding: utf-8 -*-
"""Flask config classes.

There are two configuration classes,
- ProductionConfig
- DevelopmentConfig (default)
used via a `config` dictionary as argument in `app.create_app`.
"""

import os
from dotenv import load_dotenv

basedir = os.path.abspath(os.path.dirname(__file__))
load_dotenv(os.path.join(basedir, ".env"))


class Config:
    """Set Base Flask configuration vars.

    Each variable in the Config class is a reserved Flask config variable name
    """

    SECRET_KEY = os.environ.get("SECRET_KEY") or "e2pn-secret-key"

    VERSION = "2.0.4"

    SQLALCHEMY_TRACK_MODIFICATIONS = False

    MAIL_SERVER = os.environ.get("MAIL_SERVER") or "lalrelay.in2p3.fr"
    MAIL_PORT = int(os.environ.get("MAIL_PORT") or 465)
    MAIL_USE_TLS = False
    MAIL_USE_SSL = True
    # TODO Pourquoi les 2 lignes suivantes ne fonctionnent pas ?
    # MAIL_USE_TLS = os.environ.get('MAIL_USE_TLS')  # is not None
    # MAIL_USE_SSL = os.environ.get('MAIL_USE_SSL')  # is not None
    MAIL_USERNAME = os.environ.get("MAIL_USERNAME")
    MAIL_PASSWORD = os.environ.get("MAIL_PASSWORD")
    ADMINS = ["antoine.perus@ijclab.in2p3.fr"]

    TEXT_LENGTH = 100
    ITEMS_PER_PAGE = 1000

    URL_SERVER = "http://e2pn.ijclab.in2p3.fr/"

    @staticmethod
    def init_app(app):  # noqa: D102
        pass


class ProductionConfig(Config):
    """Production config vars."""

    DEBUG = False
    TESTING = False
    SQLALCHEMY_DATABASE_URI = os.environ.get(
        "PROD_SQLALCHEMY_DATABASE_URI"
    ) or "sqlite:///" + os.path.join(basedir, "db/e2pn_Prod.db")


class DevelopmentConfig(Config):
    """Development config vars.

    If the setting TESTING is set to True, emails will be suppressed.
    See https://flask-mail.readthedocs.io/en/latest/#unit-tests-and-suppressing-emails
    Environment variable FLASK_MAIL_TESTING is set in .env file.
    """

    DEBUG = True
    # TESTING = not os.environ.get('FLASK_MAIL_TESTING') or True
    if os.environ.get("FLASK_MAIL_TESTING"):
        TESTING = False
    else:
        TESTING = True

    SQLALCHEMY_DATABASE_URI = os.environ.get(
        "DATABASE_URL"
    ) or "sqlite:///" + os.path.join(basedir, "db/e2pn.db")


# Ajoute cette classe à la fin de ton fichier config.py
class TestingConfig(Config):
    """Testing config vars."""
    TESTING = True
    DEBUG = False  # Désactive le mode debug pour les tests
    SQLALCHEMY_DATABASE_URI = 'sqlite:///:memory:'  # Base éphémère
    WTF_CSRF_ENABLED = False  # Désactive CSRF pour les tests
    SECURITY_PASSWORD_SALT = 'test-salt'  # Nécessaire pour Flask-Security
    SECURITY_PASSWORD_HASH = 'plaintext'  # Désactive le hachage des mots de passe (UNIQUEMENT pour les tests !)

# Mets à jour le dictionnaire config
config = {
    "development": DevelopmentConfig,
    "production": ProductionConfig,
    "testing": TestingConfig,  # Ajoute la configuration de test
    "default": DevelopmentConfig,
}