# syntax=docker/dockerfile:1
# escape=\
# check=error=true
FROM alpine:3.20
LABEL page.break="always"
CMD ["echo", "directives active"]
