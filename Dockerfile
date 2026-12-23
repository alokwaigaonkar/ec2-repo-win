From python:3.12-slim AS build
WORKDIR /build
COPY requirements.txt
RUN pip install --prefix=/install -r requirements.txt
