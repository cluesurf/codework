type MaybeBuilder() =
    member _.Bind(value, next) = Option.bind next value
    member _.Return(value) = Some value

let maybe = MaybeBuilder()

let safeDivide numerator denominator =
    if denominator = 0 then None else Some (numerator / denominator)

let maybeDivideChain a b c =
    maybe {
        let! first = safeDivide a b
        let! second = safeDivide first c
        return second + 1
    }

printfn "%A" (maybeDivideChain 20 2 5)
printfn "%A" (maybeDivideChain 20 0 5)
