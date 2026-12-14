-- Compile directly to a standalone native binary via Lake or `lean -c` + `leanc`:
--   lake build hello && .lake/build/bin/hello
def greeting (name : String) : String :=
  s!"Hello, {name}!"

def main : IO Unit :=
  IO.println (greeting "Ada")
