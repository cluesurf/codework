let stringLengthOrMinusOne (value: obj) =
    match value with
    | :? string as text -> text.Length
    | _ -> -1

printfn "%d" (stringLengthOrMinusOne (box "hello"))
printfn "%d" (stringLengthOrMinusOne (box 42))
