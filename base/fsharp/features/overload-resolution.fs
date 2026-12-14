type Describer =
    static member Describe(value: int) = $"int: {value}"
    static member Describe(value: string) = $"text: {value}"
    static member Describe(first: int, second: int) = $"pair: {first + second}"

printfn "%s" (Describer.Describe(42))
printfn "%s" (Describer.Describe("hi"))
printfn "%s" (Describer.Describe(3, 4))
