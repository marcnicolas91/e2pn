# -*- coding: utf-8 -*-
"""Material Authorization Blueprint creation."""
from flask import Blueprint

# pylint: disable=invalid-name
auth_bp = Blueprint("auth", __name__)

# Import at the bottom to avoid circular dependencies
# pylint: disable=wrong-import-position
from app.auth import routes  # noqa: E402,F401
