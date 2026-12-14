module SignificantIndentation

classifySign : Int -> String
classifySign n =
  if n > 0
    then "positive"
    else if n == 0
      then "zero"
      else "negative"

positiveLabel : String
positiveLabel = classifySign 5

zeroLabel : String
zeroLabel = classifySign 0

negativeLabel : String
negativeLabel = classifySign (-2)
