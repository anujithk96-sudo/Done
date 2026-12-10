# Railway deployment image for the existing Telegram bot.
FROM python:3.10-slim

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

# FFmpeg is used by the existing video processing and thumbnail features.
RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg git gcc g++ make \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt ./
RUN python -m pip install --upgrade pip setuptools wheel \
    && python -m pip install -r requirements.txt

COPY . .

# bot.py already starts the bot and its PORT-based health endpoint.
CMD ["python", "bot.py"]
