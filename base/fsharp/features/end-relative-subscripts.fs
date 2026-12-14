open System

let lastTwo (values: int[]) =
    let last = values[Index.FromEnd(1).GetOffset(values.Length)]
    let penultimate = values[Index.FromEnd(2).GetOffset(values.Length)]
    (last, penultimate)

// With `--langversion:preview`, F# also supports `values[^0]` and `values[^1]`.
printfn "%A" (lastTwo [| 10; 20; 30; 40; 50 |])
