let emptyList<'T> : 'T list = []

let usePureEmpty () =
    (1 :: emptyList, "a" :: emptyList)

// Mutable cells are restricted to one concrete type rather than remaining polymorphic.
let boxCell: int list ref = ref []
boxCell.Value <- [ 1 ]
// boxCell.Value <- [ "a" ] // compile error: expected int list

printfn "%A" (usePureEmpty ())
printfn "%A" boxCell.Value
