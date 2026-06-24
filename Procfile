release: python jarvis_project/manage.py migrate
web: gunicorn jarvis_project.wsgi:application --bind 0.0.0.0:$PORT
