# -*- coding: utf-8 -*-
"""Material entry point."""

import os

from flask_security import Security,  SQLAlchemyUserDatastore

from app import create_app, db
from app.models import (
    User,
    Material,
    Brand, Type,
    Place,
    Role,
    Comment,
    # Repair,
    # Stored, Place
)


app = create_app(os.getenv('FLASK_ENVIRONMENT') or 'default')

# Setup Flask-Security
user_datastore = SQLAlchemyUserDatastore(db, User, Role)
security = Security(app, user_datastore)


@app.shell_context_processor
def make_shell_context():
    """Create a shell context that adds the DB instance and models to the shell session."""
    return {
        'db': db,
        'User': User,
        'Material': Material,
        'Brand': Brand,
        'Type': Type,
        'Comment': Comment,
        'Place': Place
        # 'Repair': Repair,
        # Stored': Stored,
    }


def get_count_comment_waiting_validation(username_to_query):
    """Calculate count of new comment between to login of admin

    Return the count
    """
    user_login = User.query.filter_by(username=username_to_query).first()
    all_new_comment =  Comment.query.where(Comment.status == "en attente").count()

    return all_new_comment


def get_ids_new_comment(username_to_query):
    user_login = User.query.filter_by(username=username_to_query).first()
    # comments_id = Comment.query.where(Comment.added_on.between(user_login.previous_login, user_login.last_login))
    comments_id = Comment.query.where(Comment.status == "en attente")
    comments_ids_url = ""
    for comment_id in comments_id:
        comments_ids_url += "comments_ids="+str(comment_id.id)+"&"
    return comments_ids_url[:-1]


def get_id_mater_from_markdown(reference):
    _id = reference.split("?")[1].split(">")[0].split("=")[1]
    mater = Material.query.filter_by(id=reference).first()
    return _id


app.add_template_filter(get_count_comment_waiting_validation)
app.add_template_filter(get_ids_new_comment)
app.add_template_filter(get_id_mater_from_markdown)


if __name__ == '__main__':
    app.run(host=os.environ['FLASK_HOST'], port=os.environ['FLASK_PORT'])

