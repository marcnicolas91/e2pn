#!/bin/bash

# shellcheck source=/dev/null

kill -9 $(pgrep -f -u debian 'material.py')
