FROM ubuntu:22.04

RUN apt update && apt install -y \
    git curl ca-certificates \
    build-essential \
    python3 python3-pip \
    nodejs npm \
    openssh-client

WORKDIR /workspace
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

CMD ["/entrypoint.sh"]
