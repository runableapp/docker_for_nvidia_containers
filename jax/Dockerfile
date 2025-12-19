FROM nvcr.io/nvidia/jax:25.08-maxtext-py3
RUN pip install --no-cache-dir jupyterlab
ENTRYPOINT ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root", "--notebook-dir=/workspace"]

