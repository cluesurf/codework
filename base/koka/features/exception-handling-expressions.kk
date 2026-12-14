fun parse-strict(text : string) : exn int
  match parse-int(text)
    Just(n) -> n
    Nothing -> throw("invalid integer: " ++ text)

pub fun parse-or-default(text : string, fallback : int) : int
  match try({ parse-strict(text) })
    Ok(n) -> n
    Error(_) -> fallback

pub fun main()
  println(parse-or-default("42", 0))
  println(parse-or-default("bad", 0))
