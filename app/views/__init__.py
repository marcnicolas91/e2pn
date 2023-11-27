# flake8: noqa
""" E2PN Views module."""


from .brands import BrandView
from .comments import DetailsCommentView, CommentsView
from .materials import MaterialsAdminIndexView, MaterialView
from .owners import OwnerView
from .places import PlaceView
from .types import TypeModelView, TypeLOVView
from .users import UserAdmin
from .reservations import ReservationView
from .formation import FormationView
