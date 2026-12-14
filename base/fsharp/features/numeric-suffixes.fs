let small = 255uy
let wide = 1000L
let ratio = 0.5f

printfn "%d (%d byte)" small sizeof<byte>
printfn "%d (%d bytes)" wide sizeof<int64>
printfn "%.1f (%d bytes)" ratio sizeof<float32>
