FROM python:3.10
WORKDIR /app
COPY . /app
COPY wheels /tmp/wheels
RUN pip install --no-index --find-links=/tmp/wheels flask
