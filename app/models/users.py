"""User Database Model."""

from flask_security.models import fsqla

from app import db


class User(fsqla.FsUserMixin, db.Model):
    """Define a User with its password management.

    The mixin class 'FsUserMixin' is provided by Flask-Security-Too; it gives
    some generic implementations that are appropriate for our user model class.
    """

    __tablename__: str = "user"

    roles = db.relationship(
        "Role", secondary="roles_users", backref=db.backref("user", lazy="dynamic")
    )

    def __repr__(self):  # noqa: D105
        return f"<User {self.username}>"

    def __str__(self):
        return self.username
