from flask_login import login_user
from app import db
from datetime import date
from app import db
from app.models import Place, Reservation, Formation

# def func(x):
#     return x + 1


# def test_answer():
#     assert func(3) == 4

def test_superadmin_access_material(client, app, superadmin_user):
    """Test that a superadmin can access a restricted view."""
    with app.test_request_context():
        superadmin_user = db.session.merge(superadmin_user) 
        login_user(superadmin_user)
        response = client.get('/material/')
        assert response.status_code == 200

def test_admin_can_access_home(client, app, admin_user):
    """Test that a regular admin CANNOT access a superadmin-only view."""
    with app.test_request_context():
        admin_user = db.session.merge(admin_user)
        login_user(admin_user)
        response = client.get('/admin/')
        assert response.status_code == 200

#test that more than one reservation cant be made for the same place at the same time

#the corresponding level of uders can do the corresponding level of actions (reservation, materials, comments,...)