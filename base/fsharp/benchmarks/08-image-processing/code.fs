module Code

open System
open System.Globalization
open System.Text
open System.Threading.Tasks

[<Struct>]
type ImageOutput =
    { PgmBytes: byte[]
      MinByte: int
      MaxByte: int
      Mean: float
      PixelSum: int64 }

let inline clampInt (value: int) (lo: int) (hi: int) =
    if value < lo then lo
    elif value > hi then hi
    else value

let parseP6Header (raw: byte[]) =
    let mutable index = 0
    let len = raw.Length
    let tokens = ResizeArray<string>(4)

    while tokens.Count < 4 && index < len do
        while index < len && (let b = raw.[index] in b = 32uy || b = 9uy || b = 10uy || b = 13uy) do
            index <- index + 1
        if index < len && raw.[index] = 35uy then
            while index < len && raw.[index] <> 10uy do
                index <- index + 1
        else
            let start = index
            while index < len && (let b = raw.[index] in b <> 32uy && b <> 9uy && b <> 10uy && b <> 13uy && b <> 35uy) do
                index <- index + 1
            if index > start then
                tokens.Add(Encoding.ASCII.GetString(raw, start, index - start))

    if tokens.Count < 4 || tokens.[0] <> "P6" || Int32.Parse(tokens.[3], CultureInfo.InvariantCulture) <> 255 then
        raise (InvalidOperationException("Expected binary P6 PPM with maxval 255"))

    (Int32.Parse(tokens.[1], CultureInfo.InvariantCulture),
     Int32.Parse(tokens.[2], CultureInfo.InvariantCulture),
     index + 1)

let runRows (workers: int) (rowCount: int) (body: int -> unit) =
    if workers <= 1 then
        for y = 0 to rowCount - 1 do
            body y
    else
        let opts = ParallelOptions(MaxDegreeOfParallelism = workers)
        Parallel.For(0, rowCount, opts, Action<int>(body)) |> ignore

let processImage (raw: byte[]) (outW: int) (outH: int) (workers: int) : ImageOutput =
    let inW, inH, offset = parseP6Header raw

    let inCount = inW * inH
    let gray = Array.zeroCreate<float> inCount
    for i = 0 to inCount - 1 do
        let p = offset + i * 3
        gray.[i] <- 0.299 * float raw.[p] + 0.587 * float raw.[p + 1] + 0.114 * float raw.[p + 2]

    let outCount = outW * outH
    let resized = Array.zeroCreate<float> outCount
    runRows workers outH (fun dy ->
        let sy = if outH > 1 then float dy * float (inH - 1) / float (outH - 1) else 0.0
        let y0 = int (Math.Floor(sy))
        let y1 = min (y0 + 1) (inH - 1)
        let fy = sy - float y0
        let oneMinusFy = 1.0 - fy
        let rowY0 = y0 * inW
        let rowY1 = y1 * inW
        let outRow = dy * outW
        for dx = 0 to outW - 1 do
            let sx = if outW > 1 then float dx * float (inW - 1) / float (outW - 1) else 0.0
            let x0 = int (Math.Floor(sx))
            let x1 = min (x0 + 1) (inW - 1)
            let fx = sx - float x0
            let oneMinusFx = 1.0 - fx
            resized.[outRow + dx] <-
                oneMinusFx * oneMinusFy * gray.[rowY0 + x0] +
                fx * oneMinusFy * gray.[rowY0 + x1] +
                oneMinusFx * fy * gray.[rowY1 + x0] +
                fx * fy * gray.[rowY1 + x1])

    let weights = [| 1.0; 4.0; 6.0; 4.0; 1.0 |]
    let blurred = Array.zeroCreate<float> outCount
    runRows workers outH (fun y ->
        let outRow = y * outW
        for x = 0 to outW - 1 do
            let mutable acc = 0.0
            for ky = -2 to 2 do
                let sy = clampInt (y + ky) 0 (outH - 1) * outW
                let wy = weights.[ky + 2]
                for kx = -2 to 2 do
                    let sx = clampInt (x + kx) 0 (outW - 1)
                    acc <- acc + resized.[sy + sx] * wy * weights.[kx + 2]
            blurred.[outRow + x] <- acc / 256.0)

    let edges = Array.zeroCreate<float> outCount
    runRows workers outH (fun y ->
        let ym1 = clampInt (y - 1) 0 (outH - 1) * outW
        let y0 = y * outW
        let yp1 = clampInt (y + 1) 0 (outH - 1) * outW
        for x = 0 to outW - 1 do
            let xm1 = clampInt (x - 1) 0 (outW - 1)
            let xp1 = clampInt (x + 1) 0 (outW - 1)
            let gx =
                -blurred.[ym1 + xm1] + blurred.[ym1 + xp1] -
                2.0 * blurred.[y0 + xm1] + 2.0 * blurred.[y0 + xp1] -
                blurred.[yp1 + xm1] + blurred.[yp1 + xp1]
            let gy =
                -blurred.[ym1 + xm1] - 2.0 * blurred.[ym1 + x] - blurred.[ym1 + xp1] +
                blurred.[yp1 + xm1] + 2.0 * blurred.[yp1 + x] + blurred.[yp1 + xp1]
            edges.[y0 + x] <- Math.Sqrt(gx * gx + gy * gy))

    let mutable minVal = Double.PositiveInfinity
    let mutable maxVal = Double.NegativeInfinity
    for i = 0 to outCount - 1 do
        let mag = edges.[i]
        if mag < minVal then minVal <- mag
        if mag > maxVal then maxVal <- mag

    let headerBytes = Encoding.ASCII.GetBytes(sprintf "P5\n%d %d\n255\n" outW outH)
    let outBytes = Array.zeroCreate<byte> (headerBytes.Length + outCount)
    Buffer.BlockCopy(headerBytes, 0, outBytes, 0, headerBytes.Length)

    let span = maxVal - minVal
    let mutable minByte = 255
    let mutable maxByte = 0
    let mutable pixelSum = 0L

    for i = 0 to outCount - 1 do
        let value =
            if span < 1e-12 then
                0
            else
                clampInt (int (Math.Floor((edges.[i] - minVal) * 255.0 / span + 0.5))) 0 255
        outBytes.[headerBytes.Length + i] <- byte value
        if value < minByte then minByte <- value
        if value > maxByte then maxByte <- value
        pixelSum <- pixelSum + int64 value

    let mean = float pixelSum / float outCount
    { PgmBytes = outBytes
      MinByte = minByte
      MaxByte = maxByte
      Mean = mean
      PixelSum = pixelSum }
