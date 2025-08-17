# Dockerfile (Option A: repo root layout)
FROM python:3.12-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 PIP_NO_CACHE_DIR=1 PORT=8000 UVICORN_WORKERS=2
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY . .
EXPOSE 8000
CMD ["sh","-c","uvicorn app:app --host 0.0.0.0 --port $PORT --workers $UVICORN_WORKERS"]
