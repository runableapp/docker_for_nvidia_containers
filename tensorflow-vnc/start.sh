#!/bin/bash

# Start X server
Xvfb :0 -screen 0 1024x768x16 &
echo "Started Xvfb"
export DISPLAY=:0

# Wait for X server to be ready (max 10 seconds)
for i in {1..10}; do
    if xdpyinfo -display :0 > /dev/null 2>&1; then
        echo "X server is ready"
        break
    fi
    echo "Waiting for X server..."
    sleep 1
done

# Start Fluxbox
fbsetroot -solid '#222222'
fluxbox > /tmp/fluxbox.log 2>&1 &
echo "Started Fluxbox"

# Start VNC
x11vnc -forever -usepw -display :0 -shared -rfbport 5900 &
echo "Started x11vnc"

# Start JupyterLab
exec jupyter lab --ip=0.0.0.0 --port=8888 --no-browser --allow-root --notebook-dir=/workspace --NotebookApp.token=''
