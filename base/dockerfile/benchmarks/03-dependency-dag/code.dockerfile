# syntax=docker/dockerfile:1.7

FROM alpine:3.20 AS compile
WORKDIR /workspace
COPY src/main.c src/config.h ./src/
RUN mkdir -p build && cc -O2 -o build/app.bin src/main.c

FROM alpine:3.20 AS test
WORKDIR /workspace
COPY --from=compile /workspace/build/app.bin ./build/app.bin
COPY tests/suite.json ./tests/suite.json
RUN ./build/app.bin --self-test tests/suite.json > build/test-report.json

FROM alpine:3.20 AS package
WORKDIR /workspace
COPY --from=compile /workspace/build/app.bin ./build/app.bin
COPY --from=test /workspace/build/test-report.json ./build/test-report.json
RUN mkdir -p dist && tar -czf dist/service-1.0.0.tar.gz build/app.bin build/test-report.json

FROM scratch AS artifact
COPY --from=package /workspace/dist/service-1.0.0.tar.gz /dist/service-1.0.0.tar.gz
