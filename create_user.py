import os

from flask import Flask, render_template_string
from flask_security import  hash_password
from flask_security import Security, SQLAlchemyUserDatastore
# from database import db_session, init_db
from app.models import (
    Brand,
    Comment,
    Material,
    Place,
    Role,
    Type,
    User,
    Formation,
    Reservation,
)
from app import create_app, db
    
app = create_app(os.getenv("FLASK_ENVIRONMENT") or "default")

# Setup Flask-Security
user_datastore = SQLAlchemyUserDatastore(db, User, Role)
security = Security(app, user_datastore)


# one time setup
with app.app_context():
    if not security.datastore.find_user(username="e2pnuser"):
        security.datastore.create_user(id=10, username="e2pnuser", password=hash_password("admin"), roles=["admin"])
    db.session.commit()



