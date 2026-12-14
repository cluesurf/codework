def classifySign (n : Int) : String :=
  if n > 0 then
    "positive"
  else if n == 0 then
    "zero"
  else
    "negative"

#eval [5, 0, -3].map classifySign
