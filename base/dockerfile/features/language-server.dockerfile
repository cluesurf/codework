# Dockerfile stage and ARG symbols provide hover and go-to-definition in LSP
FROM alpine:3.20 AS greet
ARG NAME="Ada"
ENV GREETING="Hello, ${NAME}!"

FROM scratch
COPY --from=greet /etc/os-release /os-release
