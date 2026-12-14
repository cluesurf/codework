let classifySign n =
    if n > 0 then
        "positive"
    elif n = 0 then
        "zero"
    else
        "negative"

printfn "%s" (classifySign 5)
printfn "%s" (classifySign 0)
printfn "%s" (classifySign -2)
