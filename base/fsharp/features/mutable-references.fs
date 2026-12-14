let addFive (cell: int ref) =
    cell.Value <- cell.Value + 5

let total = ref 10
addFive total
printfn "%d" total.Value
