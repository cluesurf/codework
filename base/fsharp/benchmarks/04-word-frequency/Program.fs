open System
open System.Collections.Generic
open System.Globalization
open System.IO
open System.Text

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

        let counts = Dictionary<string, int>(StringComparer.Ordinal)
        let mutable wordBuf = Array.zeroCreate<byte> 64
        let mutable wordLen = 0
        let mutable total = 0L

        let recordWord () =
            let word = Encoding.ASCII.GetString(wordBuf, 0, wordLen)
            match counts.TryGetValue(word) with
            | true, c -> counts.[word] <- c + 1
            | false, _ -> counts.[word] <- 1
            total <- total + 1L
            wordLen <- 0

        for i = 0 to data.Length - 1 do
            let b = data.[i]
            if (b >= 65uy && b <= 90uy) || (b >= 97uy && b <= 122uy) then
                let lower = if b <= 90uy then b + 32uy else b
                if wordLen = wordBuf.Length then
                    Array.Resize(&wordBuf, wordBuf.Length * 2)
                wordBuf.[wordLen] <- lower
                wordLen <- wordLen + 1
            elif wordLen > 0 then
                recordWord ()

        if wordLen > 0 then
            recordWord ()

        let entries = ResizeArray<KeyValuePair<string, int>>(counts)
        entries.Sort(Comparison(fun (a: KeyValuePair<string, int>) (b: KeyValuePair<string, int>) ->
            let cmp = b.Value.CompareTo(a.Value)
            if cmp <> 0 then cmp else String.CompareOrdinal(a.Key, b.Key)))

        let sb = StringBuilder()
        let limit = Math.Min(Math.Max(0, topN), entries.Count)
        for i = 0 to limit - 1 do
            let entry = entries.[i]
            sb.Append(entry.Key).Append(' ').Append(entry.Value).Append('\n') |> ignore

        sb.Append("total ").Append(total).Append(" unique ").Append(counts.Count) |> ignore
        Console.WriteLine(sb.ToString())
        0
