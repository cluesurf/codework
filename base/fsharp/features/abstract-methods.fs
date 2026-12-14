[<AbstractClass>]
type Shape() =
    abstract Area: unit -> float
    member this.Summary() = sprintf "area=%.1f" (this.Area())

type Rectangle(width: float, height: float) =
    inherit Shape()
    override _.Area() = width * height

let rect = Rectangle(4.0, 5.0)
printfn "%s" (rect.Summary())
// let invalid = Shape() // compile error: cannot instantiate abstract class
