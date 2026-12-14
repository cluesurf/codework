open System

type Summer =
    static member SumAll([<ParamArray>] values: int[]) =
        Array.sum values

printfn "%d" (Summer.SumAll(1, 2, 3, 4))
printfn "%d" (Summer.SumAll())
