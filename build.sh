#!/bin/bash
# Build the builder image
docker build -t debian-builder .

# Ensure hooks are executable
chmod +x config/hooks/live/*.chroot

# Execute the build
docker run --privileged -it --rm \
    -v "$(pwd):/build" \
    debian-builder \
    /bin/bash -c "lb clean && lb config --architectures amd64 --linux-flavours amd64 --debian-installer live && lb build"