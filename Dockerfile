FROM python:3.10
WORKDIR /app
COPY . /app
COPY wheels /tmp/wheels
RUN pip install --no-index --find-links=/tmp/wheels --no-deps flask blinker click werkzeug jinja2 itsdangerous importlib-metadata zipp
RUN cp -r /app/venv/lib/python3.8/site-packages/markupsafe* /usr/local/lib/python3.10/site-packages/
