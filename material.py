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
    Role
    # Repair, Comment,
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
        # 'Repair': Repair,
        # 'Comment': Comment,
        # 'Stored': Stored,
        'Place': Place
    }


if __name__ == '__main__':
    app.run(host=os.environ['FLASK_HOST'], port=os.environ['FLASK_PORT'])

