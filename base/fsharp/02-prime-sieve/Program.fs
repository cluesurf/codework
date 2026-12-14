open System
open System.Globalization

[<EntryPoint>]
let main argv =
    let limit =
        if argv.Length >= 1 then
            Int32.Parse(argv.[0], CultureInfo.InvariantCulture)
        else
            1000000

    if limit < 2 then
        printfn "0 0 0"
        0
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

        printfn "%d %d %d" count lastPrime sum
        0
