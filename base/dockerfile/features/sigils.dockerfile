# syntax=docker/dockerfile:1
FROM alpine:3.20
ARG COUNT=2
ENV SCORES="10 20"
ENV META_ACTIVE=1
RUN set -- $SCORES && echo $((COUNT + $#))
