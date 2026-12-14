let addOne x = x + 1
let square x = x * x

let applyAll operations initial =
    List.fold (fun current operation -> operation current) initial operations

printfn "%d" (applyAll [ addOne; square ] 3)
