def String.words (text : String) : List String :=
  text.splitOn " "

def tokens : List String :=
  "alpha beta gamma".words

def tokenCount : Nat :=
  tokens.length
