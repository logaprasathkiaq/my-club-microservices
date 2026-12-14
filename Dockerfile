FROM python:3.10-slim

ARG SERVICE_DIR

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY ${SERVICE_DIR}/ .

CMD ["python", "app.py"]
