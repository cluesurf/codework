// `baml-lsp` reports hover signature `(name: string) -> string`
// and jumps directly from call sites to this declaration.
function greet(name: string) -> string {
  `Hello, ${name}!`
}

function main() -> void {
  let message = greet("Ada");
  log.info(message);
}
