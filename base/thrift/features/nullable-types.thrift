// Explicit optional field indicates a nullable string on the wire
struct NickLookup {
  1: optional string nickname,
}

service ProfileService {
  NickLookup findNick(1: required i64 id),
  i32 nickLength(1: required i64 id),
}
