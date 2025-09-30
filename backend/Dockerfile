# backend/Dockerfile
# FROM python:3.11-slim
FROM python:3.11-slim-bookworm


RUN apt-get update \
 && apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    gcc \
    curl \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/*


ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    POETRY_VIRTUALENVS_CREATE=false

# workdir
WORKDIR /app

# install pip dependencies
COPY backend/requirements.txt .
RUN pip install --upgrade pip
RUN pip install -r requirements.txt

# copy project
COPY backend/ ./

# collect static files (will run at image build time; ensure settings use env vars)
RUN python manage.py collectstatic --noinput || true

# expose port (gunicorn)
EXPOSE 8000

# default command
CMD ["gunicorn", "portfolio_backend.wsgi:application", "--bind", "0.0.0.0:8000", "--workers", "3", "--timeout", "120"]
