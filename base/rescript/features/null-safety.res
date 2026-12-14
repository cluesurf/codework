let findCity = (code: string): option<string> =>
  switch code {
  | "BKY" => Some("Berkeley")
  | _ => None
  }

let cityOrUnknown = (code: string): string =>
  findCity(code)->Option.getOr("unknown")

assert(cityOrUnknown("BKY") == "Berkeley")
assert(cityOrUnknown("ZZZ") == "unknown")
Console.log((cityOrUnknown("BKY"), cityOrUnknown("ZZZ")))
