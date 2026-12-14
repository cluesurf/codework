// Named and numbered fields allow order-independent struct binding
struct ConnectOptions {
  1: required string host,
  2: required i32 port,
  3: required bool tls,
}

const ConnectOptions DEFAULT_TARGET = {
  "tls": true,
  "port": 443,
  "host": "example.com",
}

service NetworkService {
  string connect(1: required ConnectOptions options),
}
