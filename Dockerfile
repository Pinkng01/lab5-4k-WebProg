FROM python:3.12-slim-trixie
WORKDIR /opt/orderapi
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 ORDER_DB=/data/orders.sqlite3
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app/ app/
RUN groupadd --gid 10001 orderapi \
    && useradd --uid 10001 --gid 10001 --no-create-home --shell /usr/sbin/nologin orderapi \
    && mkdir -p /data \
    && chown 10001:10001 /data
USER 10001:10001
EXPOSE 8000
CMD ["gunicorn", "--bind", "0.0.0.0:8000", "--workers", "1", "--threads", "2", "--access-logfile", "-", "app.main:create_app()"]
