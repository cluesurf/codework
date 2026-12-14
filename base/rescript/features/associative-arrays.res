// Uses ReScript's standard `Dict` module for string-keyed associative arrays.
let lookupUpdatedScore = (name: string): option<int> => {
  let scores: Dict.t<int> = Dict.fromArray([
    ("ada", 95),
    ("lin", 88),
    ("sam", 91),
  ])
  scores->Dict.set("lin", 92)
  scores->Dict.get(name)
}

assert(lookupUpdatedScore("lin") == Some(92))
assert(lookupUpdatedScore("ada") == Some(95))
Console.log((lookupUpdatedScore("lin"), lookupUpdatedScore("ada")))
