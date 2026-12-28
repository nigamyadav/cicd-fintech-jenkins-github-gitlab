# Pin the base image by digest in real use; tag shown for readability.
FROM python:3.12-slim
RUN useradd --create-home --uid 10001 appuser
WORKDIR /srv
COPY app/ ./app/
USER appuser
EXPOSE 8080
HEALTHCHECK --interval=15s --timeout=3s CMD python3 -c "import urllib.request; urllib.request.urlopen('http://localhost:8080/healthz')"
CMD ["python3", "app/payments.py"]
