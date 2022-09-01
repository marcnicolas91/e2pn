MESSAGE ?= $(shell bash -c 'read -p "Migration message: " msg; echo $$msg')

ELASTICSEARCH = /usr/local/elasticsearch-7.1.0/bin/elasticsearch

E2PNVM = debian@134.158.74.198
E2PNDBDIR = /usr/local/project/e2pn/db/
E2PNDBNAME = e2pn_from_app.db

.PHONY: help run migrate upgrade db test elastic
.PHONY: check flake8 pylint mypy pytype pycycle black

.DEFAULT :
	@$(MAKE) help

help:
	@echo " migrate            generate migration"
	@echo " upgrade            update database"
	@echo " db                 edit database"
	@echo " test               run unit tests"
	@echo " run                run server application"
	@echo " elastic            run elasticsearch server"
	@echo " check              run static and coding rules checkers"
	@echo " bddvm2local        get database file from VM with filename : ${E2PNDBNAME}"
	@echo " bddlocal2vm        push new database file to VM"
	@echo " poe2req            generate requirements.txt file"

elastic:
	$(ELASTICSEARCH) &>/dev/null &

run:
	flask run --reload

migrate:
	flask db migrate -m "$(MESSAGE)"

upgrade:
	flask db upgrade

db:
	sqlite3 db/e2pn.db

test:
	python tests/test.py

black:
	./venv/bin/black app

poe2req:
	echo "# Generated with \
  #  poetry export --without-hashes | sed 's/;.*$$//' >> requirements.txt \
  " > requirements.txt
	poetry export --without-hashes | sed "s/;.*$$//" >> requirements.txt

doc:
	mkdocs serve

site:
	mkdocs build


check: flake8 pylint mypy pytype pycycle

# flake8 is a coding rules checker
# ignore D202 No blank lines allowed after function docstring
flake8:
	@echo " "
	@echo "=== Checking with flake8… ==="
	-flake8 --ignore=D202 \
            ./material.py \
            ./config.py \
            ./app/models.py \
            ./app/auth/__init__.py \
            ./app/auth/forms.py \
            ./app/auth/email.py \
            ./app/auth/routes.py \
            ./app/__init__.py \
            ./app/email.py \
            ./app/search.py \
            ./app/errors/handlers.py \
            ./app/errors/__init__.py \
            ./app/main/__init__.py \
            ./app/main/forms.py \
            ./app/main/routes.py \
            ./tests/test.py

# pylint is a coding rules checker
pylint:
	@echo " "
	@echo "=== Checking with pylint… ==="
	-pylint \
     --load-plugins pylint_flask_sqlalchemy \
     --load-plugins pylint_flask \
     ./app/*.py \
     ./app/*/*.py

mypy:
	@echo " "
	@echo "=== Checking with mypy… ==="
	-mypy --ignore-missing-imports -p app


# Pytype is a static analyzer from Google (https://pypi.org/project/pytype/)
pytype:
	@echo " "
	@echo "=== Checking with pytype… ="
	-pytype app

# pycycle analyzes the imports and looks for imports that may cause 
# a circular dependency problem. See https://github.com/bndr/pycycle
pycycle:
	@echo " "
	@echo "=== Checking with pycycle… ==="
	pycycle --here

# Download database file from E2PN APP
bddvm2local:
	scp $(E2PNVM):$(E2PNDBDIR)e2pn.db db/e2pn_from_app.db

# Upload database file to E2PN APP
bddlocal2vm:
	cp db/e2pn.db $(E2PNVM):$(E2PNDBDIR)
