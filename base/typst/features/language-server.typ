// Tinymist (official Typst LSP) reports hover info and go-to-definition
// for `greet` inside any LSP-capable editor.
#let greet(name) = {
  "Hello, " + name + "!"
}

#greet("Ada")
