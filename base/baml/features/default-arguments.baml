function greet(name: string, punctuation: string = "!") -> string {
  `Hello, ${name}${punctuation}`
}

function main() -> void {
  log.info(greet("Ada"));
  log.info(greet("Ada", punctuation: "?"));
}
