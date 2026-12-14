# syntax=docker/dockerfile:1
FROM alpine:3.20
COPY <<SQL /app/query.sql
SELECT id
FROM users
SQL
CMD ["cat", "/app/query.sql"]
