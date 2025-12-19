#!/bin/bash

# Start X server
Xvfb :0 -screen 0 1280x800x24 -fbdir /tmp -auth /tmp/.Xauthority &
echo "Started Xvfb"

# Wait for X server to be ready (max 10 seconds)
for i in {1..10}; do
    if xdpyinfo -display :0 > /dev/null 2>&1; then
        echo "X server is ready"
        break
    fi
    echo "Waiting for X server..."
    sleep 1
done

# Set display for all subsequent GUI commands
export DISPLAY=:0

# Ensure X is fully initialized
sleep 2

# Start Fluxbox
fbsetroot -solid '#222222'
fluxbox > /tmp/fluxbox.log 2>&1 &
echo "Started Fluxbox"

# Start VNC
x11vnc -forever -usepw -display :0 -shared -rfbport 5900 -auth guess  &
echo "Started x11vnc on port 5900"
wait

# Start JupyterLab
#exec jupyter lab --ip=0.0.0.0 --port=8888 --no-browser --allow-root --notebook-dir=/workspace --NotebookApp.token=''
