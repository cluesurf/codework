module SelectiveImports

module S = Stats

// Bind only `min` and `max` locally without opening all of `Stats`.
// Referencing `abs (-3)` unqualified is an unbound-identifier compile error.
let min = S.min
let max = S.max

let lower : int = min 3 7
let upper : int = max 3 7
