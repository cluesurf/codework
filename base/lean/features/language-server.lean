-- Official Lean 4 LSP server (`lean --server`) reports hover signature
-- `greet (name : String) : String` and source definition location live in any LSP editor.
def greet (name : String) : String :=
  s!"Hello, {name}!"

def message : String :=
  greet "Ada"
