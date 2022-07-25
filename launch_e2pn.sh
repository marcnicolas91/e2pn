#!/bin/bash

# shellcheck source=/dev/null
export FLASK_APP=material.py \
  && export FLASK_HOST="127.0.0.1" \
  && export FLASK_PORT=8080 \
  && source ./venv/bin/activate \
  && python material.py >> e2pn.logs &

