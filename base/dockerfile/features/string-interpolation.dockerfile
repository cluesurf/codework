FROM alpine:3.20
ARG NAME="Ada"
ARG UNREAD_COUNT=3
ENV STATUS="Hello, ${NAME} (${UNREAD_COUNT} unread)"
CMD ["sh", "-c", "printf '%s\n' \"$STATUS\""]
