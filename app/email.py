# -*- coding: utf-8 -*-
"""Material Email utilities."""

from threading import Thread

from flask import current_app
from flask_mail import Message

from app import mail


def send_async_email(app, msg):
    """Send the email asynchronously in the background."""
    with app.app_context():
        mail.send(msg)


def send_email(subject, sender, recipients, text_body, html_body):
    """Send a mail in its thread.

    Flask-Mail extension need to know the application instance is because it has
    its configuration stored in the app.config object.
    'current_app' (as other context variables) can only be used inside their context,
    which is associated with a particular thread. As we have worker threads there
    that need to use one of these objects, the only way in order to give this thread
    the app instance, is by passing 'current_app._get_current_object()'.
    The thread cannot invoke 'current_app' itself because it does not have the Flask
    app context.
    See:
    https://www.reddit.com/r/flask/comments/3hd8j2/current_app_vs_current_app_get_current_object
    """
    msg = Message(subject, sender=sender, recipients=recipients)
    msg.body = text_body
    msg.html = html_body
    Thread(
        target=send_async_email,
        args=(
            current_app._get_current_object(),
            msg,
        ),  # pylint: disable=protected-access
    ).start()
