#!/bin/bash

# Start Jupyter Lab in the background
jupyter lab --ip=0.0.0.0 --port=8888 --no-browser --allow-root --notebook-dir=/workspace --ServerApp.token='' &

# Start ComfyUI (assuming it's in /workspace/ComfyUI)
#cd /workspace/ComfyUI
#python main.py --port 8188 &
