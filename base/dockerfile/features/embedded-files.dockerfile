# syntax=docker/dockerfile:1
FROM alpine:3.20
COPY <<EOF /app/version.txt
1.4.0
EOF
CMD ["cat", "/app/version.txt"]
