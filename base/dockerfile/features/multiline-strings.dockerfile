# syntax=docker/dockerfile:1
FROM alpine:3.20
COPY <<EOF /app/address.txt
Line 1
Line 2
EOF
CMD ["cat", "/app/address.txt"]
