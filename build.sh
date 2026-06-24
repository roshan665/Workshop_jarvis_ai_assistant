#!/bin/bash
set -o errexit

pip install -r requirements.txt
python jarvis_project/manage.py collectstatic --no-input
python jarvis_project/manage.py migrate
