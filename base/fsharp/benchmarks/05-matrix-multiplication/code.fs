module Code

open System.Globalization

[<Struct>]
type MatrixSummary =
    { Size: int
      Trace: float
      Sum: float
      First: float
      Middle: float
      Last: float }

let fmt (v: float) =
    let normalized = if abs v < 1e-12 then 0.0 else v
    normalized.ToString("F6", CultureInfo.InvariantCulture)

let multiply (n: int) (a: float[]) (b: float[]) : float[] =
    let count = n * n
    let c = Array.zeroCreate<float> count
    for row = 0 to n - 1 do
        let iRow = row * n
        for k = 0 to n - 1 do
            let aik = a.[iRow + k]
            let kRow = k * n
            for j = 0 to n - 1 do
                c.[iRow + j] <- c.[iRow + j] + aik * b.[kRow + j]
    c

let summarize (n: int) (c: float[]) : MatrixSummary =
    let count = n * n
    let mutable trace = 0.0
    for d = 0 to n - 1 do
        trace <- trace + c.[d * n + d]

    let mutable sum = 0.0
    for idx = 0 to count - 1 do
        sum <- sum + c.[idx]

    let mid = n / 2
    { Size = n
      Trace = trace
      Sum = sum
      First = c.[0]
      Middle = c.[mid * n + mid]
      Last = c.[count - 1] }
