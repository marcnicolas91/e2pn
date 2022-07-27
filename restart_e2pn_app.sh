#!/bin/bash


# shellcheck source=/dev/null
PID_E2PN=$(pgrep -f -u debian '/usr/local/project/e2pn/venv/bin/python /usr/local/project/e2pn/material.py')
DATE=$(date)


if [ -z "$PID_E2PN" ]
then
	echo "$DATE : APPLICATION E2PN arretée, on la relance" >> /usr/local/project/e2pn/restart_e2pn.log
	cd /usr/local/project/e2pn \
	  && ./launch_e2pn_app.sh >> /usr/local/project/e2pn/restart_e2pn.log
fi
