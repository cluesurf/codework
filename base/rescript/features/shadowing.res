let value = "42"
let value = value->Int.fromString->Option.getOr(0)
let value = value * 2

assert(value == 84)
Console.log(value)
