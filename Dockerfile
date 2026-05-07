FROM node:22-trixie-slim

# Install Python and uv for the agent to use.
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
        python3 \
        python3-venv \
        python3-pip \
        ca-certificates \
        curl \
 && ln -sf /usr/bin/python3 /usr/local/bin/python \
 && rm -rf /var/lib/apt/lists/*

# Install uv (Astral) into a system location available to all users.
RUN curl -LsSf https://astral.sh/uv/install.sh \
        | env UV_INSTALL_DIR=/usr/local/bin UV_UNMANAGED_INSTALL=1 sh

RUN npm install -g @mariozechner/pi-coding-agent

# Pre-create a writable home so `pi` can create ~/.pi regardless of the
# UID the container is run as (e.g. `docker run --user $(id -u)`).
ENV HOME=/home/node
RUN mkdir -p /home/node/.pi/agent/sessions \
 && chmod -R 777 /home/node

WORKDIR /workspace

ENTRYPOINT ["pi"]