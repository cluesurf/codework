type Node = Node of label: string * values: int list

let first = Node ("a", [ 1; 2 ])
let second = Node ("a", [ 1; 2 ])
let third = Node ("a", [ 1; 3 ])

printfn "%b" (first = second)
printfn "%b" (first = third)
