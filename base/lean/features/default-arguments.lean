def greet (name : String) (punctuation : String := "!") : String :=
  s!"Hello, {name}{punctuation}"

def excited : String := greet "Ada"
def curious : String := greet "Ada" "?"
