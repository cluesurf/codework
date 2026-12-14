let inline powerFixed (baseValue: int) (exponent: int) =
    match exponent with
    | 0 -> 1
    | 1 -> baseValue
    | 2 -> baseValue * baseValue
    | 3 -> baseValue * baseValue * baseValue
    | 5 ->
        let squared = baseValue * baseValue
        squared * squared * baseValue
    | count ->
        let mutable result = 1
        for _ in 1 .. count do
            result <- result * baseValue
        result

printfn "%d" (powerFixed 4 3)
printfn "%d" (powerFixed 2 5)
