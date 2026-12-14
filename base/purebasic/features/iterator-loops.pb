EnableExplicit

NewList words.s()
AddElement(words()) : words() = "ant"
AddElement(words()) : words() = "bear"
AddElement(words()) : words() = "cat"

Define total.i = 0
ForEach words()
  total + Len(words())
Next
Debug total
