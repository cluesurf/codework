# syntax=docker/dockerfile:1.7

ARG IMAGE_REPO=ghcr.io/example/web-api
ARG IMAGE_TAG=v1.4.2
ARG APP_ENV=prod
ARG APP_PORT=8080
ARG APP_REPLICAS=3
ARG APP_USER_UID=10001

FROM alpine:3.20 AS policy-check

ARG IMAGE_TAG
ARG APP_ENV
ARG APP_PORT
ARG APP_REPLICAS
ARG APP_USER_UID

RUN set -eu; \
    test -n "${IMAGE_TAG}"; \
    test "${APP_PORT}" -ge 1 && test "${APP_PORT}" -le 65535; \
    test "${APP_REPLICAS}" -ge 1; \
    if [ "${APP_ENV}" = "prod" ]; then test "${APP_REPLICAS}" -ge 2; fi; \
    test "${APP_USER_UID}" -gt 0

FROM ${IMAGE_REPO}:${IMAGE_TAG} AS runtime

ARG APP_PORT
ARG APP_USER_UID

COPY --from=policy-check /etc/os-release /tmp/policy-verified
USER ${APP_USER_UID}:${APP_USER_UID}
EXPOSE ${APP_PORT}
