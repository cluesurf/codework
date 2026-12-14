let firstOrDefault items fallback =
    match items with
    | first :: _ -> first
    | [] -> fallback

let firstNumber = firstOrDefault [ 10; 20 ] 0
let firstLabel = firstOrDefault [] "none"
printfn "%d %s" firstNumber firstLabel
