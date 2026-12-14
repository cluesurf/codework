// Typed exception with exhaustive error kind enum in throws clause
enum PortErrorKind {
  EMPTY = 1,
  OUT_OF_RANGE = 2,
}

exception PortError {
  1: required PortErrorKind kind,
  2: optional string detail,
}

service PortParser {
  i32 parsePort(1: required string text)
    throws (1: PortError err),
}
