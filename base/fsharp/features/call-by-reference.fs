let swapValues (left: byref<int>) (right: byref<int>) =
    let saved = left
    left <- right
    right <- saved

let mutable alpha = 10
let mutable beta = 25
swapValues &alpha &beta
printfn "alpha=%d beta=%d" alpha beta
