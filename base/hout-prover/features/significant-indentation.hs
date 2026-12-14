classifySign :: Int -> String
classifySign n =
  if n > 0
    then "positive"
    else
      if n == 0
        then "zero"
        else "negative"

main :: IO ()
main = print (classifySign 5, classifySign 0, classifySign (-3))
