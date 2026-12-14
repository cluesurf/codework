FROM alpine:3.20
ENV GREETING="Hello, \"world\"\n"
RUN printf '%b' "$GREETING" | wc -c
CMD ["sh", "-c", "printf '%b' \"$GREETING\""]
