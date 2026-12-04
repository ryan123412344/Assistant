FROM python:3.13-slim
ENV PYTHONUNBUFFERED=1 DATA_DIR=/data PORT=8080
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY assistant ./assistant
RUN useradd -m app && mkdir -p /data && chown app /data
USER app
EXPOSE 8080
CMD ["python", "-m", "assistant"]
