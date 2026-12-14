def greeting : String :=
  "Hello, \"world\"\n"

def greetingLength : Nat :=
  greeting.length

def endsWithNewline : Bool :=
  greeting.endsWith "\n"
