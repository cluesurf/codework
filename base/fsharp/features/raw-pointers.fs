#nowarn "9" "51"
open Microsoft.FSharp.NativeInterop

let mutateThroughPointer () =
    let mutable count = 10
    let ptr: nativeptr<int> = &&count
    NativePtr.write ptr 25
    count

printfn "%d" (mutateThroughPointer ())
