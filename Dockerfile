# Builder runs on the build host's arch and cross-compiles for the target,
# so no stage compiles under QEMU emulation.
FROM --platform=$BUILDPLATFORM golang:1.25.0-bookworm AS builder
ARG TARGETOS TARGETARCH
WORKDIR /app
RUN git clone --branch=v1.9.7 https://github.com/AlexxIT/go2rtc.git
WORKDIR /app/go2rtc
COPY patches /patches
RUN git apply /patches/*.patch
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH go build -v -o go2rtc

FROM ghcr.io/alexxit/go2rtc:1.9.9
COPY --from=builder /app/go2rtc/go2rtc /usr/local/bin/go2rtc
