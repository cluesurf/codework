def classifySign (n : Int) : String :=
  if n > 0 then
    "positive"
  else if n == 0 then
    "zero"
  else
    "negative"

def positiveLabel : String := classifySign 5
def zeroLabel : String := classifySign 0
def negativeLabel : String := classifySign (-2)
