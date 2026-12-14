# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN total=$(( 10 + \
  20 + \
  30 )) && \
  echo "$total"
