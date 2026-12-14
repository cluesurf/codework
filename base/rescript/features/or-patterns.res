let isWeekend = (day: string): bool =>
  switch day {
  | "Sat" | "Sun" => true
  | _ => false
  }

assert(isWeekend("Sat") == true)
assert(isWeekend("Sun") == true)
assert(isWeekend("Mon") == false)
Console.log((isWeekend("Sat"), isWeekend("Sun"), isWeekend("Mon")))
