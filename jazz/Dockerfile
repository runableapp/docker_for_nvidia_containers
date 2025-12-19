# ──────────────────────────────
# Final working version – Dec 2025
# ──────────────────────────────
FROM node:18.20.4-alpine

# Install everything we need
RUN apk add --no-cache \
    git \
    python3 \
    py3-pip \
    gcc \
    g++ \
    make \
    && npm install -g concurrently

WORKDIR /app

# This is the magic line that bypasses PEP 668
ENV PIP_BREAK_SYSTEM_PACKAGES=1

# Clone and run everything at container start (always fresh code)
CMD ["/bin/sh", "-c", "\
    echo 'Cloning latest jaaz...' && \
    rm -rf /app/jaaz && \
    git clone --depth 1 https://github.com/11cafe/jaaz.git /app/jaaz && \
    \
    echo 'Installing Python backend dependencies...' && \
    cd /app/jaaz/server && \
    python3 -m pip install -r requirements.txt --no-cache-dir && \
    \
    echo 'Installing frontend dependencies...' && \
    cd /app/jaaz/react && \
    npm install --force && \
    \
    echo 'Starting JAAZ – Frontend on :5173, Backend on :8000' && \
    concurrently \
      \"npm run dev -- --host 0.0.0.0 --port 5173\" \
      \"cd ../server && python main.py\" \
      --kill-others-on-fail \
      --prefix '[{name}]' \
      --names 'FRONTEND,BACKEND' \
"]
