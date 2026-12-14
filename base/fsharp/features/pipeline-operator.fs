open System

let capitalize (word: string) =
    if String.IsNullOrEmpty(word) then word
    else string (Char.ToUpperInvariant(word.[0])) + word.Substring(1).ToLowerInvariant()

let normalizeName (raw: string) =
    raw.Trim().Split(' ', StringSplitOptions.RemoveEmptyEntries)
    |> Array.map capitalize
    |> String.concat " "

printfn "%s" (normalizeName "  ada lovelace  ")
