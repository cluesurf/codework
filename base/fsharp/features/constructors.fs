type Rectangle(width: int, height: int) =
    do
        if width <= 0 || height <= 0 then
            invalidArg "dimensions" "Width and height must be positive"
    member _.Width = width
    member _.Height = height
    member _.Area = width * height

let rect = Rectangle(3, 6)
printfn "width=%d height=%d area=%d" rect.Width rect.Height rect.Area

try
    Rectangle(-1, 4) |> ignore
with :? System.ArgumentException as ex ->
    printfn "rejected: %s" ex.Message
