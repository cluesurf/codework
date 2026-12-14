module Test

open System
open System.IO
open System.Text

[<EntryPoint>]
let main argv =
    if argv.Length < 1 then
        Console.Error.WriteLine("Usage: program <input_file>")
        1
    else
        let lines = File.ReadAllLines(argv.[0], Encoding.UTF8)
        let sb = StringBuilder()
        let mutable first = true

        for raw in lines do
            let line = raw.Trim()
            if line.Length > 0 && line.[0] <> '#' then
                if not first then
                    sb.Append('\n') |> ignore
                first <- false
                sb.Append(Code.evaluateLine line) |> ignore

        Console.WriteLine(sb.ToString())
        0
