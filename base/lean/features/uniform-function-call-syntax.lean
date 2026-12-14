def String.shout (text : String) : String :=
  text.toUpper ++ "!"

def shouted : String :=
  "hello".shout
