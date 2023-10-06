"""Brand Database Model."""

from flask_security.models import fsqla

from app import db


# Define models for the users and user roles
class Role(fsqla.FsRoleMixin, db.Model):
    """Define a role."""
    __tablename__ = "role"
    id = db.Column(db.Integer(), primary_key=True)
    name = db.Column(db.String(80), unique=True)
    description = db.Column(db.String(255))
    permissions = db.Column(db.UnicodeText)

    def __str__(self):
        return f"{self.name}"


# pylint: disable=too-few-public-methods
class RolesUsers(db.Model):
    """The association between Roles and Users."""
    __tablename__ = "roles_users"
    id = db.Column(db.Integer(), primary_key=True)
    user_id = db.Column("user_id", db.Integer(), db.ForeignKey("user.id"))
    role_id = db.Column("role_id", db.Integer(), db.ForeignKey("role.id"))
