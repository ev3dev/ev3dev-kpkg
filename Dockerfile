FROM debian:trixie
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        bc bison cpio debhelper dpkg-dev flex gcc gcc-arm-linux-gnueabi git \
        kmod libc6-dev libc6-dev-armel-cross libelf-dev libssl-dev lz4 make \
        python3 rsync && \
    rm -rf /var/lib/apt/lists/*
