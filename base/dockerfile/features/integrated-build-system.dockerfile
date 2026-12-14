# syntax=docker/dockerfile:1
FROM golang:1.22-alpine AS greet-cli
WORKDIR /src
COPY . .
RUN go build -o /out/greet-cli ./cmd/greet

FROM scratch AS artifact
COPY --from=greet-cli /out/greet-cli /greet-cli
ENTRYPOINT ["/greet-cli"]
