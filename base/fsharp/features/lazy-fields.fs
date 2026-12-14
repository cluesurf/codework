type Report() =
    let mutable computeCount = 0
    let summary =
        lazy (
            computeCount <- computeCount + 1
            "total=42"
        )
    member _.ComputeCount = computeCount
    member _.Summary = summary.Value

let report = Report()
printfn "before read: computeCount=%d" report.ComputeCount
let first = report.Summary
let second = report.Summary
printfn "reads: %s, %s (computeCount=%d)" first second report.ComputeCount
