// chpl-language-server (CLS) reports hover signature
// `proc greet(name: string): string` and go-to-definition over LSP.

/* Returns a greeting message for the supplied name. */
proc greet(name: string): string {
  return "Hello, " + name + "!";
}

proc main() {
  writeln(greet("Ada"));
}
