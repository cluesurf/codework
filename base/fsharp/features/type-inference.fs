let items = [ 1; 2; 3 ]
let doubled = List.map (fun x -> x * 2) items
let total = List.sum doubled
printfn "%d" total
