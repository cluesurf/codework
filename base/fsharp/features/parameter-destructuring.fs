type Point = { X: int; Y: int }

let manhattan { X = x; Y = y } =
    abs x + abs y

printfn "%d" (manhattan { X = -3; Y = 4 })
printfn "%d" (manhattan { X = 0; Y = 5 })
