exception NonPositive(string)

let parsePositive = (text: string): int =>
  switch Int.fromString(text) {
  | Some(value) if value > 0 => value
  | _ => throw(NonPositive(text))
  }

let safePositive = (text: string): int =>
  try {
    parsePositive(text)
  } catch {
  | NonPositive(_) => 0
  }

assert(safePositive("12") == 12)
assert(safePositive("-4") == 0)
Console.log((safePositive("12"), safePositive("-4")))
