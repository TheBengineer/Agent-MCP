FROM python:3.12-slim AS base

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 9876

ENV PYTHONUNBUFFERED=1
ENV MCP_PROJECT_DIR=/data

CMD ["python3", "-m", "agent_mcp.cli", "--port", "9876", "--project-dir", "/data", "--no-tui"]
