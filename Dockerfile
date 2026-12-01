FROM python:3.10
WORKDIR /app
COPY . /app
COPY wheels /tmp/wheels
RUN pip install --no-index --find-links=/tmp/wheels --no-deps flask blinker click werkzeug jinja2 itsdangerous importlib-metadata zipp
COPY markupsafe_lib/ /usr/local/lib/python3.10/site-packages/
