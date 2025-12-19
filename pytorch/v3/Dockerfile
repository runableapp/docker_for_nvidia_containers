FROM nvcr.io/nvidia/pytorch:25.11-py3
ENV DEBIAN_FRONTEND=noninteractive

# Install system packages
RUN apt-get update && apt-get install -y \
    sudo ffmpeg x11vnc xvfb fluxbox xterm x11-utils net-tools wget curl tmux tree fzf powerline libsox-dev \
    && usermod -aG sudo ubuntu \
    && echo 'ubuntu ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/ubuntu \
    && chmod 0440 /etc/sudoers.d/ubuntu \
    && rm -rf /var/lib/apt/lists/* 

ENV USER_NAME=${USER_NAME}

# Copy startup script
COPY --chown=${USER_NAME}:${USER_NAME} start.sh /home/${USER_NAME}/start.sh
COPY --chown=${USER_NAME}:${USER_NAME} tmux.conf /home/${USER_NAME}/.tmux.conf
COPY --chown=${USER_NAME}:${USER_NAME} vimrc.conf /home/${USER_NAME}/.vimrc

USER ${USER_NAME}
WORKDIR /home/${USER_NAME}

# powerline and PATH setup
RUN echo 'source /usr/share/powerline/bindings/bash/powerline.sh' >> /home/${USER_NAME}/.bashrc
RUN echo 'export PATH=$PATH:~/.local/bin' >> /home/${USER_NAME}/.bashrc

# VNC
RUN mkdir -p /home/${USER_NAME}/.vnc 
RUN x11vnc -storepasswd ahd1013 /home/${USER_NAME}/.vnc/passwd

# Install Python packages
RUN pip install --no-cache-dir notebook scipy imageio moviepy matplotlib


# Set the entrypoint
ENTRYPOINT /home/${USER_NAME}/start.sh

