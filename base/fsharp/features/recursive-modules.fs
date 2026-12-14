module rec Parity =
    module Even =
        let isEven n =
            if n = 0 then true else Odd.isOdd (n - 1)

    module Odd =
        let isOdd n =
            if n = 0 then false else Even.isEven (n - 1)

printfn "%b" (Parity.Even.isEven 4)
printfn "%b" (Parity.Odd.isOdd 4)
printfn "%b" (Parity.Odd.isOdd 7)
