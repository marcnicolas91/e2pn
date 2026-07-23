# tests/conftest.py
import pytest
from app import create_app, db
from app.models import User
from app.models.roles import Role, RolesUsers

@pytest.fixture
def app():
    """Create a Flask app instance in test mode."""
    app = create_app("testing")
    app.config['TESTING'] = True
    app.config['SQLALCHEMY_DATABASE_URI'] = 'sqlite:///:memory:'
    app.config['WTF_CSRF_ENABLED'] = False
    app.config['SECURITY_PASSWORD_SALT'] = 'test-salt'
    app.config['SECURITY_PASSWORD_HASH'] = 'plaintext'

    with app.app_context():
        db.create_all()
        yield app
        db.drop_all()

@pytest.fixture
def client(app):
    """Create a test client for the Flask app."""
    return app.test_client()

@pytest.fixture
def runner(app):
    return app.test_cli_runner()

@pytest.fixture
def superadmin_user(app):
    """Create a user with the 'superadmin' role."""
    with app.app_context():
        role = Role.query.filter_by(name='superadmin').first()
        if not role:
            role = Role(name='superadmin', description='Super Administrator')
            db.session.add(role)
            db.session.commit()

        user = User(
            username='superadmin',
            password='superadmin',
            email='superadmin@example.com',
            active=True,
            fs_uniquifier='superadmin-unique-id'
        )
        db.session.add(user)
        db.session.commit()

        role_user = RolesUsers(user_id=user.id, role_id=role.id)
        db.session.add(role_user)
        db.session.commit()

        # Retourne l'utilisateur dans le contexte de la session
        return user

@pytest.fixture
def admin_user(app):
    """Create a user with the 'admin' role."""
    with app.app_context():
        role = Role.query.filter_by(name='admin').first()
        if not role:
            role = Role(name='admin', description='Administrator')
            db.session.add(role)
            db.session.commit()

        user = User(
            username='admin',
            password='admin',
            email='admin@example.com',
            active=True,
            fs_uniquifier='admin-unique-id'
        )
        db.session.add(user)
        db.session.commit()

        role_user = RolesUsers(user_id=user.id, role_id=role.id)
        db.session.add(role_user)
        db.session.commit()

        return user

@pytest.fixture
def regular_user(app):
    """Create a regular user (no special role)."""
    with app.app_context():
        user = User(
            username='user',
            password='user',
            email='user@example.com',
            active=True,
            fs_uniquifier='user-unique-id'
        )
        db.session.add(user)
        db.session.commit()
        return user