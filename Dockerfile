FROM debian:bookworm

# We only need live-build and the tools to create the ISO image
RUN apt-get update && apt-get install -y \
    live-build \
    python3 \
    xorriso \
    isolinux \
    syslinux-common \
    debian-archive-keyring \
    curl \
    && apt-get clean

WORKDIR /build