pub fun parse-positive(text : string) : exn int
  match parse-int(text)
    Just(n) | n > 0 -> n
    _ -> throw("expected a positive integer")

pub fun safe-positive(text : string) : int
  match try({ parse-positive(text) })
    Ok(n) -> n
    Error(_) -> 0

pub fun main()
  println(safe-positive("12"))
  println(safe-positive("-4"))
