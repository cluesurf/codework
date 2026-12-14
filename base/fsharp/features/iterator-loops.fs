let totalChars (words: string list) =
    let mutable total = 0
    for word in words do
        total <- total + word.Length
    total

printfn "%d" (totalChars [ "ant"; "bear"; "cat" ])
printfn "%d" (totalChars [])
