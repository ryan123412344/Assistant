FROM python:3.13-slim
WORKDIR /src
COPY *.zip /src/
RUN python -m zipfile -e /src/*.zip /src/x && mv /src/x/classroom-assistant /app
WORKDIR /app
RUN pip install --no-cache-dir -r requirements.txt
ENV PYTHONUNBUFFERED=1 DATA_DIR=/data PORT=8080
CMD ["python", "-m", "assistant"]
