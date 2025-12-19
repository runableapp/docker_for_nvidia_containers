FROM nvcr.io/nvidia/pytorch:25.08-py3
RUN pip install --no-cache-dir jupyterlab
COPY start.sh /start.sh
RUN chmod +x /start.sh
ENTRYPOINT ["/start.sh"]