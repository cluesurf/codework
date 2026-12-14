let isReady = true
let hasError = false

let canRun = isReady && !hasError
let blocked = !isReady || hasError
let compared = false || 3 > 5
let isBool = Type.typeof(isReady) == #boolean
// Integers cannot be used as booleans: `if 1 { ... }` fails at compile time.

assert(canRun == true)
assert(blocked == false)
assert(compared == false)
assert(isBool == true)
Console.log((canRun, blocked, compared, isBool))
