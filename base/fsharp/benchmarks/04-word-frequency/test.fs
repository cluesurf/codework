module Test

open System
open System.Globalization
open System.IO

[<EntryPoint>]
let main argv =
    if argv.Length < 1 then
        Console.Error.WriteLine("Usage: program <input_file> [top_n]")
        1
    else
        let data = File.ReadAllBytes(argv.[0])
        let topN =
            if argv.Length >= 2 then
                Int32.Parse(argv.[1], CultureInfo.InvariantCulture)
            else
                10

        Console.WriteLine(Code.wordFrequency data topN)
        0
