FROM python:3.11-slim

WORKDIR /app

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

COPY requirements-serve.txt .

RUN pip install --no-cache-dir -r requirements-serve.txt

RUN pip install --no-cache-dir torch --index-url https://download.pytorch.org/whl/cpu

COPY app/ ./app/
COPY src/ ./src/

# Download and extract the production model from GitHub Releases
RUN python -c "import os, urllib.request, zipfile; os.makedirs('/app/models', exist_ok=True); urllib.request.urlretrieve('https://github.com/sammmy30/TicketRouter_EL_Samyuktha-q8-/releases/download/model-v1.0.0/ticketrouter-model-v1.zip', '/tmp/model.zip'); zipfile.ZipFile('/tmp/model.zip').extractall('/app/models'); os.remove('/tmp/model.zip')"

CMD ["sh", "-c", "uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-8000}"]
