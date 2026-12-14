module Test

open System
open System.Globalization

[<EntryPoint>]
let main argv =
    let requestedDepth =
        if argv.Length >= 1 then
            Int32.Parse(argv.[0], CultureInfo.InvariantCulture)
        else
            14

    Console.WriteLine(Code.runTrees requestedDepth)
    0
