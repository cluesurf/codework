FROM alpine:3.20
ARG NAME="Ada"
ARG PUNCTUATION="!"
# Override with: docker build --build-arg PUNCTUATION=? .
ENV MESSAGE="Hello, ${NAME}${PUNCTUATION}"
CMD ["sh", "-c", "echo \"$MESSAGE\""]
