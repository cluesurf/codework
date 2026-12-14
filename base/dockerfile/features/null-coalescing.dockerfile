FROM alpine:3.20
ARG TIMEOUT
# Replaces unset/empty TIMEOUT with 30 while preserving explicit 0
ENV EFFECTIVE_TIMEOUT="${TIMEOUT:-30}"
CMD ["sh", "-c", "echo $EFFECTIVE_TIMEOUT"]
