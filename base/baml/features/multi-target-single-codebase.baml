// One shared BAML source file runs standalone on the BAML VM and generates
// idiomatic typed clients for TypeScript, Python, Go, Java, and C#.
pub function greet(name: string) -> string {
  `Hello, ${name}!`
}

function main() -> void {
  log.info(greet("Ada"));
}
