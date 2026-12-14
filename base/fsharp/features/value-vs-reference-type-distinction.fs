[<Struct>]
type PointStruct =
    val mutable X: int
    new(x: int) = { X = x }

type PointClass(x: int) =
    member val X = x with get, set

let originalStruct = PointStruct(1)
let mutable copyStruct = originalStruct
copyStruct.X <- 99

let originalClass = PointClass(1)
let copyClass = originalClass
copyClass.X <- 99

printfn "struct: original=%d copy=%d" originalStruct.X copyStruct.X
printfn "class: original=%d copy=%d" originalClass.X copyClass.X
