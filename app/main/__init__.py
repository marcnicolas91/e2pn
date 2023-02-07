# -*- coding: utf-8 -*-
"""Material Main Blueprint creation."""

from flask import Blueprint

# pylint: disable=invalid-name
main_bp = Blueprint("main", __name__)

# Import at the bottom to avoid circular dependencies
# pylint: disable=wrong-import-position
from app.main import routes  # noqa: E402,F401
