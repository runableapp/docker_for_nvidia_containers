# PyTorch Image Container Setup

## Step-by-Step Instructions

### 1. Build and Start the Base Container

```bash
docker compose build
docker compose up -d
```

### 2. Access the Running Container

```bash
docker compose exec pytorch-image bash
```

### 3. Manually Install ComfyUI and Stable Diffusion WebUI

Inside the container shell, follow the official installation instructions for ComfyUI and Stable Diffusion WebUI.

Example:
```bash
# For ComfyUI
mkdir -p /workspace/image
cd /workspace/image
git clone https://github.com/comfyanonymous/ComfyUI.git
cd ComfyUI
pip install -r requirements.txt

# For Stable Diffusion WebUI
cd /workspace/iamge
git clone https://github.com/AUTOMATIC1111/stable-diffusion-webui.git
cd stable-diffusion-webui
pip install -r requirements.txt
```
*(Adjust paths and commands as needed for your setup.)*

### 4. Commit the Container as a New Image

First, find the container ID:
```bash
docker ps -a
```
Then commit the container:
```bash
docker commit <container_id> pytorch-image:custom
```

### 5. Modify `start.sh` to Launch ComfyUI and WebUI

Edit `/start.sh` in your build context to include commands to start ComfyUI and WebUI, for example:
```bash
#!/bin/bash
jupyter lab --ip=0.0.0.0 --port=8888 --no-browser --allow-root --ServerApp.token='' --ServerApp.password='' --notebook-dir=/workspace &
cd /workspace/ComfyUI && python main.py --port 8188 &
cd /learn/stable-diffusion-webui && python webui.py --port 7860 &
wait
```

### 6. Rebuild and Start the Container with the Updated Image and Script

```bash
docker compose build
docker compose up -d
```

### 7. Access Services

- **JupyterLab:** http://localhost:9889
- **ComfyUI:** http://localhost:9188
- **Stable Diffusion WebUI:** http://localhost:8860
- **VNC:** localhost:6900

---

*Update this README as needed for your workflow and customizations.*