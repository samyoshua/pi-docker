FROM node:22-trixie-slim

RUN npm install -g @mariozechner/pi-coding-agent

# Pre-create a writable home so `pi` can create ~/.pi regardless of the
# UID the container is run as (e.g. `docker run --user $(id -u)`).
ENV HOME=/home/node
RUN mkdir -p /home/node/.pi/agent/sessions \
 && chmod -R 777 /home/node

WORKDIR /workspace

ENTRYPOINT ["pi"]