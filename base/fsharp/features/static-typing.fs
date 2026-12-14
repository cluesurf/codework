let lineTotal (unitPrice: int) (quantity: int) : int =
    unitPrice * quantity

let total: int = lineTotal 15 3
printfn "%d" total
