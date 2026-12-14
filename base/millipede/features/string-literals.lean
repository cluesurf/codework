def greeting : String :=
  "Hello, \"world\"\n"

def hasTrailingNewline : Bool :=
  greeting.endsWith "\n" && greeting.contains '"'

#eval (greeting.length, hasTrailingNewline)
