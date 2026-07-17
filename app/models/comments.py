"""Comment Database Model."""

from app import db

status_Comment_Enum = db.Enum("en attente", "validé", "archivé", name="comment_status")


# pylint: disable=too-few-public-methods
class Comment(db.Model):
    """Define a Comment.

    A Material has many Comments, and a Comment has one Material.
    'Comment.id_material' is the foreign key of the relationship between Material
    and Comment.
    """

    __tablename__ = "comment"

    id = db.Column(db.Integer, primary_key=True)
    id_material = db.Column(
        db.Integer, db.ForeignKey("material.id", ondelete="CASCADE", onupdate="CASCADE")
    )

    comment_txt = db.Column(db.Text, nullable=False)
    ens_name = db.Column(db.String(25))
    ens_mail = db.Column(db.String(45))
    status = db.Column(status_Comment_Enum)
    added_on = db.Column(db.DateTime, nullable=False, default="")

    __table_args__ = (
        db.CheckConstraint("status IN ('en attente', 'validé', 'archivé')"),
    )

    def __repr__(self):  # noqa: D105
        return f"<Comment {self.id}-{self.status}>"
