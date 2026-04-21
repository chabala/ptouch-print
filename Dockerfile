# syntax=docker/dockerfile:1
FROM debian:bookworm-20260406-slim AS build
RUN apt-get update && \
    apt-get install -y git cmake gettext libgd-dev libusb-1.0-0-dev && \
    rm -rf /var/lib/apt/lists/* && \
    git clone https://github.com/chabala/ptouch-print.git /app && \
    cd /app && \
    ./compile.sh

FROM scratch
COPY --from=build /app/build/ptouch-print /ptouch-print
ENTRYPOINT ["/ptouch-print"]
CMD ["--version"]

# https://docs.docker.com/build/building/export/
# DOCKER_BUILDKIT=1 docker build -t ptouch-print --output=. .
