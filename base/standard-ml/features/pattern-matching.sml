fun classifyScore score =
  case score of
    100 => "perfect"
  | n =>
      if n >= 80 andalso n <= 99 then "strong"
      else if n >= 60 andalso n <= 79 then "passing"
      else "retry"

val () =
  print (
    classifyScore 100 ^ ", " ^
    classifyScore 88 ^ ", " ^
    classifyScore 65 ^ ", " ^
    classifyScore 42 ^ "\n"
  )
