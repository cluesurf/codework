// Requires the FSharp.Data NuGet package (CsvProvider type provider).
open FSharp.Data

type People = CsvProvider<"name,age\nAda,36">

let sample = People.GetSample()
let firstRow = sample.Rows |> Seq.head

printfn "%s:%d" firstRow.Name firstRow.Age
// firstRow.UnknownField // compile error: member not found on provided type
