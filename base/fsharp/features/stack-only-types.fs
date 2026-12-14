open System
open System.Runtime.CompilerServices

[<IsByRefLike; Struct>]
type ByteCursor =
    val Data: ReadOnlySpan<byte>
    val mutable Position: int
    new(data: ReadOnlySpan<byte>) = { Data = data; Position = 0 }
    member this.Advance() =
        this.Position <- this.Position + 1
        this.Data[this.Position]

let readSecond () =
    let bytes = [| 1uy; 2uy; 3uy |]
    let mutable cursor = ByteCursor(ReadOnlySpan(bytes))
    cursor.Advance()

// Boxing ByteCursor onto the heap is rejected at compile time.
printfn "%d" (readSecond ())
