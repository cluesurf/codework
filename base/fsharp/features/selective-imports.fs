[<RequireQualifiedAccess>]
module Stats =
    let min a b = if a < b then a else b
    let max a b = if a > b then a else b
    let absValue x = if x < 0 then -x else x

let min = Stats.min
let max = Stats.max

printfn "%d" (min 3 7)
printfn "%d" (max 3 7)
// absValue -3 // compile error: absValue was not selectively imported
