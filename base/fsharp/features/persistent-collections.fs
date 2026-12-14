open System.Collections.Immutable

let deriveVersion () =
    let baseVector = ImmutableList.Create(1, 2, 3)
    let nextVector = baseVector.Add(4)
    (Seq.toList baseVector, Seq.toList nextVector)

printfn "%A" (deriveVersion ())
