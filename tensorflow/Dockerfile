FROM nvcr.io/nvidia/tensorflow:25.02-tf2-py3
RUN pip install --no-cache-dir jupyterlab scipy imageio moviepy matplotlib
RUN apt-get update && apt-get install -y ffmpeg
ENTRYPOINT ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root", "--notebook-dir=/workspace", "--ServerApp.token=''"]

