FROM python:3.12-slim

WORKDIR /srv/accessops
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    ACCESSOPS_ENFORCE_PAYWALL=1 \
    ACCESSOPS_DB_PATH=/srv/accessops/data/accessops.db

ADD accessops_bundle.tar.gz /srv/accessops/
RUN pip install --no-cache-dir -r requirements.txt && mkdir -p /srv/accessops/data

EXPOSE 8080
CMD ["sh", "-c", "uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-8080}"]
