FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt && apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*
COPY app ./app
COPY scripts ./scripts
COPY data ./data
COPY start.sh ./start.sh
RUN chmod +x start.sh
EXPOSE 8000
CMD ["bash", "start.sh"]
