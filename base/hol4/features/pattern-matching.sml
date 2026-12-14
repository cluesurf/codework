fun classifyScore (score : int) : string =
  case score of
      100 => "perfect"
    | n =>
        if n >= 80 andalso n <= 99 then "strong"
        else if n >= 60 andalso n <= 79 then "passing"
        else "retry"

val perfect = classifyScore 100
val strong = classifyScore 88
val passing = classifyScore 65
val retry = classifyScore 42
val checked =
  (perfect = "perfect") andalso (strong = "strong")
  andalso (passing = "passing") andalso (retry = "retry")
