# Allow build scripts to be referenced without being copied into the final image
FROM scratch AS ctx
COPY / /

# Base Image
# Based on Bluefin DX stable (Bluefin + Devloper Tools)
FROM ghcr.io/ublue-os/bluefin-dx:stable

### MODIFICATIONS
## make modifications desired in your image and install packages by modifying the build.sh script
## the following RUN directive does all the things required to run "build.sh" as recommended.

# Allows build scripts to be executable else get exit status 126
RUN chmod +x /ctx/build_files/*.sh

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=cache,dst=/var/cache \
    --mount=type=cache,dst=/var/log \
    --mount=type=tmpfs,dst=/tmp \
    /ctx/build_files/build.sh && \
    ostree container commit
    
### LINTING
## Verify final image and contents are correct.
RUN bootc container lint
