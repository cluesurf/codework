#nowarn "9"
open System
open Microsoft.FSharp.NativeInterop

let readPinned (text: string) =
    use pinned = fixed text
    let chars =
        [| for index in 0 .. text.Length - 1 -> NativePtr.get pinned index |]
    String(chars)

printfn "%s" (readPinned "abc")
