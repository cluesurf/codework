open System

let checkedAdd (left: byte) (right: byte) =
    try
        Ok (Checked.(+) left right)
    with :? OverflowException ->
        Error "overflow"

printfn "%A" (checkedAdd 200uy 50uy)
printfn "%A" (checkedAdd 250uy 10uy)
