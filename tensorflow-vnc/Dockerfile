FROM nvcr.io/nvidia/tensorflow:25.02-tf2-py3

ENV DEBIAN_FRONTEND=noninteractive

# Install system packages
RUN apt-get update && apt-get install -y \
    ffmpeg \
    x11vnc \
    xvfb \
    fluxbox \
    xterm \
    x11-utils \
    net-tools \
    wget \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Create VNC password directory for root user
RUN mkdir -p /root/.vnc \
    && x11vnc -storepasswd ahd1013 /root/.vnc/passwd

# Expose VNC port and Jupyter port
EXPOSE 5900 8888

# Install Python packages
RUN pip install --no-cache-dir \
    jupyterlab \
    scipy \
    imageio \
    moviepy \
    matplotlib

# Copy startup script
COPY start.sh /start.sh
RUN chmod +x /start.sh

# Set the entrypoint
ENTRYPOINT ["/start.sh"]
