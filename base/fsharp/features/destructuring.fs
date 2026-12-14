type Point = { X: int; Y: int }

let { X = x; Y = y } = { X = 3; Y = 4 }
let name, score = ("Ada", 42)
printfn "%s: (%d, %d) -> %d" name x y score
