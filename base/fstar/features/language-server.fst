module LanguageServer

// Verified interactively via `fstar.exe --ide` and `fstar-lsp` (VS Code / Emacs),
// providing exact hover types and go-to-definition spans for every binding.
val greet : name:string -> Tot string
let greet name =
  "Hello, " ^ name ^ "!"

let message : string = greet "Ada"
