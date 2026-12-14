// RyuJIT compiles hot CIL loops to native machine code during execution.
open System.Runtime.CompilerServices

let sumStep limit =
    let mutable total = 0L
    for value = 1 to limit do
        total <- total + int64 value
    total

printfn "%d" (sumStep 100_000)
printfn "jitEnabled=%b" RuntimeFeature.IsDynamicCodeCompiled
