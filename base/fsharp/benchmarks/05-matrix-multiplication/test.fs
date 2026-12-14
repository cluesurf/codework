module Test

open System
open System.Globalization
open System.IO
open System.Text

[<EntryPoint>]
let main argv =
    if argv.Length < 1 then
        Console.Error.WriteLine("Usage: program <input_file>")
        1
    else
        let bytes = File.ReadAllBytes(argv.[0])
        let len = bytes.Length
        let mutable pos = 0

        let nextToken () : string option =
            while pos < len && (let c = bytes.[pos] in c = 32uy || c = 9uy || c = 10uy || c = 13uy) do
                pos <- pos + 1
            if pos >= len then
                None
            else
                let start = pos
                while pos < len && (let c = bytes.[pos] in c <> 32uy && c <> 9uy && c <> 10uy && c <> 13uy) do
                    pos <- pos + 1
                Some(Encoding.ASCII.GetString(bytes, start, pos - start))

        match nextToken () with
        | None -> 1
        | Some nTok ->
            let n = Int32.Parse(nTok, CultureInfo.InvariantCulture)
            let count = n * n
            let a = Array.zeroCreate<float> count
            let b = Array.zeroCreate<float> count

            let mutable valid = true
            let mutable i = 0
            while valid && i < count do
                match nextToken () with
                | Some tok ->
                    a.[i] <- Double.Parse(tok, CultureInfo.InvariantCulture)
                    i <- i + 1
                | None -> valid <- false

            i <- 0
            while valid && i < count do
                match nextToken () with
                | Some tok ->
                    b.[i] <- Double.Parse(tok, CultureInfo.InvariantCulture)
                    i <- i + 1
                | None -> valid <- false

            if not valid then
                1
            else
                let c = Code.multiply n a b
                let s = Code.summarize n c
                Console.WriteLine(sprintf "size %d" s.Size)
                Console.WriteLine(sprintf "trace %s" (Code.fmt s.Trace))
                Console.WriteLine(sprintf "sum %s" (Code.fmt s.Sum))
                Console.WriteLine(sprintf "corners %s %s %s" (Code.fmt s.First) (Code.fmt s.Middle) (Code.fmt s.Last))
                0
