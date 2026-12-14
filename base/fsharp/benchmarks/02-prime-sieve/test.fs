module Test

open System
open System.Globalization

[<EntryPoint>]
let main argv =
    let limit =
        if argv.Length >= 1 then
            Int32.Parse(argv.[0], CultureInfo.InvariantCulture)
        else
            1000000

    let res = Code.sieve limit
    printfn "%d %d %d" res.Count res.LastPrime res.Sum
    0
