[<NoComparison>]
type Token = Token

let largest<'T when 'T : comparison> (first: 'T) (second: 'T) : 'T =
    if first >= second then first else second

printfn "%d" (largest 7 12)
printfn "%s" (largest "apple" "pear")
// largest Token Token // compile error: Token does not satisfy comparison
