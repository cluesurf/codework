let classify temp =
    let tier =
        if temp >= 30 then "hot"
        elif temp >= 15 then "mild"
        else "cold"
    tier

printfn "%s" (classify 32)
printfn "%s" (classify 20)
printfn "%s" (classify 5)
