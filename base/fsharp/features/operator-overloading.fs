type Vec2 =
    { X: int; Y: int }
    static member (+)(left: Vec2, right: Vec2) =
        { X = left.X + right.X; Y = left.Y + right.Y }

let sum = { X = 1; Y = 2 } + { X = 3; Y = 4 }
printfn "%A" sum
