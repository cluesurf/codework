open System
open System.Globalization
open System.IO
open System.Text

let fmt (v: float) =
    let normalized = if abs v < 1e-12 then 0.0 else v
    normalized.ToString("F6", CultureInfo.InvariantCulture)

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
                let c = Array.zeroCreate<float> count
                for row = 0 to n - 1 do
                    let iRow = row * n
                    for k = 0 to n - 1 do
                        let aik = a.[iRow + k]
                        let kRow = k * n
                        for j = 0 to n - 1 do
                            c.[iRow + j] <- c.[iRow + j] + aik * b.[kRow + j]

                let mutable trace = 0.0
                for d = 0 to n - 1 do
                    trace <- trace + c.[d * n + d]

                let mutable sum = 0.0
                for idx = 0 to count - 1 do
                    sum <- sum + c.[idx]

                let mid = n / 2
                Console.WriteLine(sprintf "size %d" n)
                Console.WriteLine(sprintf "trace %s" (fmt trace))
                Console.WriteLine(sprintf "sum %s" (fmt sum))
                Console.WriteLine(sprintf "corners %s %s %s" (fmt c.[0]) (fmt c.[mid * n + mid]) (fmt c.[count - 1]))
                0
