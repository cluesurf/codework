open System.Runtime.CompilerServices
open System.Runtime.InteropServices

type Diagnostics =
    static member AssertPositive
        (
            value: int,
            [<CallerFilePath; Optional; DefaultParameterValue("")>] file: string,
            [<CallerLineNumber; Optional; DefaultParameterValue(0)>] line: int
        ) =
        if value <= 0 then
            failwith $"Expected positive value at {file}:{line}"
        $"{file}:{line}"

printfn "%s" (Diagnostics.AssertPositive(5))
