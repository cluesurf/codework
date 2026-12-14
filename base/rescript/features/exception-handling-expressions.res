exception InvalidInteger(string)

let parseStrict = (text: string): int =>
  switch Int.fromString(text) {
  | Some(value) => value
  | None => throw(InvalidInteger(text))
  }

let parseOrDefault = (text: string, fallback: int): int =>
  try {
    parseStrict(text)
  } catch {
  | InvalidInteger(_) => fallback
  }

assert(parseOrDefault("42", 0) == 42)
assert(parseOrDefault("bad", 0) == 0)
Console.log((parseOrDefault("42", 0), parseOrDefault("bad", 0)))
