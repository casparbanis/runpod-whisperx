FROM pytorch/pytorch:2.6.0-cuda12.4-cudnn9-runtime

ENV DEBIAN_FRONTEND=noninteractive
ENV PIP_NO_CACHE_DIR=1
ENV PYTHONUNBUFFERED=1
ENV VIRTUAL_ENV=/opt/conda
ENV PATH="/opt/conda/bin:${PATH}"

RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    rsync \
    openssh-server \
    git \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /run/sshd /workspace /root/.ssh \
    && chmod 700 /root/.ssh

RUN python -m pip install --upgrade --no-cache-dir \
    pip==24.3.1 \
    setuptools==75.8.0 \
    wheel==0.45.1

RUN python -m pip install --no-cache-dir \
    whisperx==3.8.5 \
    transformers==4.51.3 \
    safetensors==0.5.3 \
    hf_xet==1.1.9

RUN python -m pip check

RUN touch /workspace/.archive_whisperx_image_ready

COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 22

CMD ["/start.sh"]