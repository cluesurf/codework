// Struct fields supply defaults whenever omitted at construction
struct ServerOptions {
  1: optional string host = "localhost",
  2: optional i32 port = 8080,
  3: optional bool tls = false,
}

const ServerOptions CUSTOM_PORT = {
  "port": 9000,
}
