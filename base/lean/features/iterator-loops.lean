def totalChars (words : List String) : Nat := Id.run do
  let mut total := 0
  for word in words do
    total := total + word.length
  return total

def sampleTotal : Nat := totalChars ["ant", "bear", "cat"]
def emptyTotal : Nat := totalChars []
