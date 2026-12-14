module Code

[<Struct>]
type SieveResult =
    { Count: int
      LastPrime: int
      Sum: int64 }

let sieve (limit: int) : SieveResult =
    if limit < 2 then
        { Count = 0; LastPrime = 0; Sum = 0L }
    else
        let isComposite = Array.zeroCreate<bool> (limit + 1)
        let limit64 = int64 limit
        let mutable p = 2
        while int64 p * int64 p <= limit64 do
            if not isComposite.[p] then
                let mutable m = p * p
                while m <= limit do
                    isComposite.[m] <- true
                    m <- m + p
            p <- p + 1

        let mutable count = 0
        let mutable lastPrime = 0
        let mutable sum = 0L
        for i = 2 to limit do
            if not isComposite.[i] then
                count <- count + 1
                lastPrime <- i
                sum <- sum + int64 i

        { Count = count; LastPrime = lastPrime; Sum = sum }
