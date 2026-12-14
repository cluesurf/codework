// Escape reserved ReScript keywords with `\"..."` syntax to use them as identifiers.
let readEscaped = (): string => {
  let \"type" = "widget"
  \"type"
}

let label = readEscaped()
assert(label == "widget")
Console.log(label)
