// BAML automatically bridges native types across generated host-language clients
// (Python, TypeScript, Go, Java, C#) without hand-written FFI wrappers.
pub function bridgedLength(text: string) -> int {
  text.length()
}

pub function bridgedUpper(text: string) -> string {
  text.to_upper()
}

function main() -> void {
  log.info(bridgedLength("hello"));
  log.info(bridgedUpper("hello"));
}
