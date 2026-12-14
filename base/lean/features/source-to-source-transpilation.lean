-- Transpile typed Lean 4 code into portable C source with `lean -c greet.c Greet.lean`:
def greet (name : String) : String :=
  s!"Hello, {name}!"

def main : IO Unit :=
  IO.println (greet "Ada")
