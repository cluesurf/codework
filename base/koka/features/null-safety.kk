pub fun find-city(code : string) : maybe<string>
  match code
    "BKY" -> Just("Berkeley")
    _ -> Nothing

pub fun city-or-unknown(code : string) : string
  find-city(code).default("unknown")

pub fun main()
  println(city-or-unknown("BKY"))
  println(city-or-unknown("ZZZ"))
