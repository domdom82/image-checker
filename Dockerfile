FROM ubuntu

RUN apt-get update && apt-get install -y \
    binutils \
    file \
    jq \
    pax-utils \
    python3 \
    python3-pip \
    tar \
    xz-utils \
    elfutils \
    && rm -rf /var/lib/apt/lists/*

COPY extract.sh /usr/local/bin/extract

WORKDIR /image
ENTRYPOINT [ "/bin/bash" ]