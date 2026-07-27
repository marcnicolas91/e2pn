from flask_login import login_user
from app import db
from app.models import (
    User,
    Material,
    Brand,
    Owner,
    Place,
    Formation,
    Type,
    TypeLOV,
    Comment,
    Reservation,
)
from app.views.reservations import calculate_start_end_hour

def test_superadmin_access_material(client, app, superadmin_user):
    """Superadmin can access materials."""
    with app.app_context():
        superadmin_user = db.session.merge(superadmin_user)
        login_user(superadmin_user)

        response = client.get('/material/')

        assert response.status_code == 200


def test_admin_can_access_home(client, app, admin_user):
    """Admin can access admin homepage."""
    with app.app_context():
        admin_user = db.session.merge(admin_user)
        login_user(admin_user)

        response = client.get('/admin/')

        assert response.status_code == 200


#reservation tests

def test_calculate_am_hours():
    start, end = calculate_start_end_hour(True, False)

    assert start.seconds == 30600
    assert end.seconds == 45000


def test_calculate_pm_hours():
    start, end = calculate_start_end_hour(False, True)

    assert start.seconds == 48600
    assert end.seconds == 63000

    