from app import create_app, db
from app.models import User, Role
from flask_security.utils import hash_password
import os

CONFIG_NAME = os.getenv('FLASK_CONFIG', 'development')
ADMIN_USERNAME = "admin"
ADMIN_EMAIL = "Javakhadze.Tinatin@kiu.edu.ge"
ADMIN_PASSWORD = "Tochangeit!" 

app = create_app(CONFIG_NAME)
with app.app_context():
    admin_role = Role.query.filter_by(name='admin').first()
    if not admin_role:
        admin_role = Role(name='admin')
        db.session.add(admin_role)
        db.session.commit()
        print("Admin role created.")
    user = User.query.filter_by(email=ADMIN_EMAIL).first()
    if not user:
        user = User(
            username=ADMIN_USERNAME,
            email=ADMIN_EMAIL,
            password=hash_password(ADMIN_PASSWORD),
            active=True
        )
        db.session.add(user)
        db.session.commit()
        print("Admin user created.")
    if admin_role not in user.roles:
        user.roles.append(admin_role)
        db.session.commit()
        print("Admin role assigned to user.")
    print("Done.")