#!/usr/bin/env bash
set -o errexit
set -o pipefail
set -o nounset

# Optional: pre-warm model to avoid first-request delay
python - <<'PY'
from transformers import pipeline
_ = pipeline("sentiment-analysis", model="distilbert-base-uncased-finetuned-sst-2-english")
print("✅ Model preloaded successfully")
PY

# Start FastAPI app
uvicorn app:app --host 0.0.0.0 --port $PORT
