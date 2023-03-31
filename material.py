# -*- coding: utf-8 -*-
"""Material entry point."""

import os

from flask_security import Security, SQLAlchemyUserDatastore

from app import create_app, db
from app.models import (
    UserModel,
    Material,
    Brand,
    Type,
    Place,
    RoleModel,
    Comment,
    # Repair,
    # Stored, Place
)


app = create_app(os.getenv("FLASK_ENVIRONMENT") or "default")

# Setup Flask-Security
user_datastore = SQLAlchemyUserDatastore(db, UserModel, RoleModel)
security = Security(app, user_datastore)


@app.shell_context_processor
def make_shell_context():
    """Create a shell context that adds the DB instance and models to the shell session."""
    return {
        "db": db,
        "User": UserModel,
        "Material": Material,
        "Brand": Brand,
        "Type": Type,
        "Comment": Comment,
        "Place": Place
        # 'Repair': Repair,
        # Stored': Stored,
    }


@app.template_global()
def get_count_comment_waiting_validation():
    """Calculate count of comments with 'en attente' status.

    Returns:
        int: The count of comments with status "en attente".
    """
    all_new_comments_count = Comment.query.where(
        Comment.status == "en attente"
    ).count()

    return all_new_comments_count


@app.template_global()
def get_ids_new_comment():
    """
    Retrieve the IDs of new comments with status "en attente",
    and return them as a URL parameter string.

    Returns:
        str: A string of comment IDs with status "en attente",
             formatted as a URL parameter string.
    """
    comments = Comment.query.where(
        Comment.status == "en attente"
    )

    comments_ids = [str(comment.id) for comment in comments]
    comments_ids_url = "&".join(f"comments_ids={id}" for id in comments_ids)

    return comments_ids_url


def get_id_material_from_markdown(reference):
    _id = reference.split("?")[1].split(">")[0].split("=")[1]
    return _id


def get_comments_from_ref(ref):
    mater = Material.query.filter_by(id=ref).first()
    comments = (
        Comment.query.where(Comment.id_material == mater.id)
        .where(Comment.status != "en attente")
        .order_by(Comment.added_on.desc())
    )
    return comments


app.add_template_filter(get_count_comment_waiting_validation)
app.add_template_filter(get_ids_new_comment)
app.add_template_filter(get_id_material_from_markdown)
app.add_template_filter(get_comments_from_ref)


if __name__ == "__main__":
    app.run(host=os.environ["FLASK_HOST"], port=os.environ["FLASK_PORT"])
