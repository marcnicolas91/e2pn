# -*- coding: utf-8 -*-
"""Material Error handler."""

from flask import render_template

from app import db
from app.errors import errors_bp


# pragma pylint: disable=unused-argument
@errors_bp.errorhandler(404)
def not_found_error(error):
    """Define a custom error page for the HTTP error 404.

    404 Bad request
    The request could not be fulfilled due to the incorrect syntax of the request.
    """
    return render_template('errors/404.html'), 404


@errors_bp.errorhandler(500)
def internal_error(error):
    """Define a custom error page for the HTTP error 500.

    500 Internal server error
    A generic status for an error in the server itself.
    """
    db.session.rollback()
    return render_template('errors/500.html'), 500
