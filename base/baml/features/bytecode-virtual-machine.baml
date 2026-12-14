// Compiled to BAML portable bytecode and executed on the managed VM via `baml run`.
function hello() -> string {
  "Hello, Ada!"
}

function main() -> void {
  log.info(hello());
}
