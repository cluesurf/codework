type Product = { Label: string; Price: int }

let inline printLabel (item: ^T when ^T : (member Label: string)) =
    let label = (^T : (member Label: string) item)
    $"Label is {label}"

let product = { Label = "Tea"; Price = 5 }
printfn "%s" (printLabel product)
