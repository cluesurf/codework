# syntax=docker/dockerfile:1
# Build: docker buildx build --platform linux/amd64,darwin/arm64 .
FROM --platform=$BUILDPLATFORM golang:1.22-alpine AS build
ARG TARGETOS
ARG TARGETARCH
WORKDIR /src
COPY hello.go .
RUN GOOS=$TARGETOS GOARCH=$TARGETARCH go build -o /out/hello hello.go
