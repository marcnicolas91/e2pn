# -*- coding: utf-8 -*-
"""Material Error Blueprint creation."""

from flask import Blueprint

# pylint: disable=invalid-name
errors_bp = Blueprint("errors", __name__)

# Import at the bottom to avoid circular dependencies
# pylint: disable=wrong-import-position
from app.errors import handlers  # noqa: E402,F401
