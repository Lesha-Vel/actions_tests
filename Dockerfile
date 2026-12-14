FROM docker.io/library/python:3.13-alpine
WORKDIR /app
COPY server.py requirements.txt .
RUN apk upgrade && adduser -Du 9692 py
USER py
RUN pip install -r /app/requirements.txt
LABEL org.opencontainers.image.description=DESCRIPTION
ENTRYPOINT [ "python", "/app/server.py" ]
