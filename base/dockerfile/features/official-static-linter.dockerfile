# syntax=docker/dockerfile:1
# check=error=true
# Run with: docker build --check .
FROM alpine:3.20 AS build
ARG FLAG=true
RUN test "$FLAG" = "true" && echo "lint clean"
