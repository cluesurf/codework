type IntList =
    | Empty
    | Cons of head: int * tail: IntList

let rec sumList list =
    match list with
    | Empty -> 0
    | Cons (head, tail) -> head + sumList tail

let sample = Cons (1, Cons (2, Cons (3, Empty)))
printfn "%d" (sumList sample)
printfn "%d" (sumList Empty)
