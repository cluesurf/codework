// Format deterministically into canonical project style with `baml fmt`.
function greet(name: string) -> string {
  `Hello, ${name}!`
}

function main() -> void {
  log.info(greet("Ada"));
}
