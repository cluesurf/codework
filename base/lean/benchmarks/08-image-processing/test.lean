def clampNat (v : Int) (hi : Nat) : Nat :=
  if v < 0 then 0
  else
    let n := v.toNat
    if n > hi then hi else n

def processImage (raw : ByteArray) (inW inH dataOffset outW outH : Nat) : ByteArray × Nat × Nat × Nat := Id.run do
  let inCount := inW * inH
  let mut gray := FloatArray.emptyWithCapacity inCount
  for i in [0 : inCount] do
    let p := dataOffset + i * 3
    let r := Float.ofNat (raw.get! p).toNat
    let g := Float.ofNat (raw.get! (p + 1)).toNat
    let b := Float.ofNat (raw.get! (p + 2)).toNat
    gray := gray.push (0.299 * r + 0.587 * g + 0.114 * b)

  let outCount := outW * outH
  let mut resized := FloatArray.emptyWithCapacity outCount
  let inWf := Float.ofNat (inW - 1)
  let inHf := Float.ofNat (inH - 1)
  let outWf := Float.ofNat (outW - 1)
  let outHf := Float.ofNat (outH - 1)

  for dy in [0 : outH] do
    let sy := if outH > 1 then (Float.ofNat dy) * inHf / outHf else 0.0
    let y0 := (Float.floor sy).toUInt64.toNat
    let y1 := min (y0 + 1) (inH - 1)
    let fy := sy - Float.ofNat y0
    let oneMinusFy := 1.0 - fy
    let row0 := y0 * inW
    let row1 := y1 * inW
    for dx in [0 : outW] do
      let sx := if outW > 1 then (Float.ofNat dx) * inWf / outWf else 0.0
      let x0 := (Float.floor sx).toUInt64.toNat
      let x1 := min (x0 + 1) (inW - 1)
      let fx := sx - Float.ofNat x0
      let oneMinusFx := 1.0 - fx
      let v00 := gray.get! (row0 + x0)
      let v10 := gray.get! (row0 + x1)
      let v01 := gray.get! (row1 + x0)
      let v11 := gray.get! (row1 + x1)
      let val := oneMinusFx * oneMinusFy * v00 +
                 fx * oneMinusFy * v10 +
                 oneMinusFx * fy * v01 +
                 fx * fy * v11
      resized := resized.push val

  let weights : Array Float := #[1.0, 4.0, 6.0, 4.0, 1.0]
  let mut blurred := FloatArray.emptyWithCapacity outCount
  let maxX := outW - 1
  let maxY := outH - 1

  for y in [0 : outH] do
    let yi : Int := Int.ofNat y
    for x in [0 : outW] do
      let xi : Int := Int.ofNat x
      let mut acc : Float := 0.0
      for kyi in [0 : 5] do
        let sy := clampNat (yi + Int.ofNat kyi - 2) maxY
        let wy := weights[kyi]!
        let rowOff := sy * outW
        for kxi in [0 : 5] do
          let sx := clampNat (xi + Int.ofNat kxi - 2) maxX
          acc := acc + resized.get! (rowOff + sx) * wy * weights[kxi]!
      blurred := blurred.push (acc / 256.0)

  let mut edges := FloatArray.emptyWithCapacity outCount
  let mut minV : Float := 1e308
  let mut maxV : Float := -1e308

  for y in [0 : outH] do
    let yi : Int := Int.ofNat y
    let ym1 := clampNat (yi - 1) maxY * outW
    let y0 := y * outW
    let yp1 := clampNat (yi + 1) maxY * outW
    for x in [0 : outW] do
      let xi : Int := Int.ofNat x
      let xm1 := clampNat (xi - 1) maxX
      let xp1 := clampNat (xi + 1) maxX
      let gx := -blurred.get! (ym1 + xm1) + blurred.get! (ym1 + xp1) -
                2.0 * blurred.get! (y0 + xm1) + 2.0 * blurred.get! (y0 + xp1) -
                blurred.get! (yp1 + xm1) + blurred.get! (yp1 + xp1)
      let gy := -blurred.get! (ym1 + xm1) - 2.0 * blurred.get! (ym1 + x) - blurred.get! (ym1 + xp1) +
                blurred.get! (yp1 + xm1) + 2.0 * blurred.get! (yp1 + x) + blurred.get! (yp1 + xp1)
      let mag := Float.sqrt (gx * gx + gy * gy)
      edges := edges.push mag
      if mag < minV then minV := mag
      if mag > maxV then maxV := mag

  let span := maxV - minV
  let headerBytes := s!"P5\n{outW} {outH}\n255\n".toUTF8
  let mut outBuf := ByteArray.emptyWithCapacity (headerBytes.size + outCount)
  for i in [0 : headerBytes.size] do
    outBuf := outBuf.push (headerBytes.get! i)

  let mut minByte : Nat := 255
  let mut maxByte : Nat := 0
  let mut sum : Nat := 0

  for i in [0 : outCount] do
    let valNat : Nat :=
      if span < 1e-12 then 0
      else
        let scaled := Float.floor (((edges.get! i) - minV) * 255.0 / span + 0.5)
        if scaled < 0.0 then 0
        else if scaled > 255.0 then 255
        else scaled.toUInt64.toNat
    outBuf := outBuf.push (UInt8.ofNat valNat)
    if valNat < minByte then minByte := valNat
    if valNat > maxByte then maxByte := valNat
    sum := sum + valNat

  return (outBuf, minByte, maxByte, sum)

def pow10Nat : Nat → Nat
  | 0 => 1
  | n + 1 => 10 * pow10Nat n

def padLeftZero (s : String) (width : Nat) : String :=
  if s.length >= width then s
  else String.ofList (List.replicate (width - s.length) '0') ++ s

def floatFloorToNat (f : Float) : Nat :=
  if f <= 0.0 || f.isNaN || f.isInf then 0
  else
    let bits := f.toBits
    let expBits := ((bits >>> 52) &&& 0x7FF).toNat
    if expBits < 1023 then 0
    else
      let mantBits := (bits &&& 0x000FFFFFFFFFFFFF).toNat
      let sig := ((1 : Nat) <<< 52) + mantBits
      let shift := expBits - 1023
      if shift >= 52 then sig <<< (shift - 52)
      else sig >>> (52 - shift)

def formatFixed (x : Float) (decimals : Nat) : String :=
  if x.isNaN || x.isInf then toString x
  else
    let scaleNat := pow10Nat decimals
    let scale := Float.ofNat scaleNat
    let neg := x < 0.0
    let absX := if neg then -x else x
    let intFloat := Float.floor absX
    let fracFloat := absX - intFloat
    let fracScaled := (Float.floor (fracFloat * scale + 0.5)).toUInt64.toNat
    let carry := fracScaled / scaleNat
    let fracPart := fracScaled % scaleNat
    let intPart := floatFloorToNat intFloat + carry
    let sign := if neg && (intPart != 0 || fracPart != 0) then "-" else ""
    if decimals == 0 then
      s!"{sign}{intPart}"
    else
      s!"{sign}{intPart}.{padLeftZero (toString fracPart) decimals}"

def parseP6Header (buf : ByteArray) : IO (Nat × Nat × Nat) := do
  let len := buf.size
  let mut i := 0
  let mut tokens : Array String := #[]
  while tokens.size < 4 && i < len do
    while i < len do
      let b := buf.get! i
      if b == 32 || b == 9 || b == 10 || b == 13 then i := i + 1 else break
    if i < len && buf.get! i == 35 then -- '#'
      while i < len && buf.get! i != 10 do
        i := i + 1
      continue
    let start := i
    while i < len do
      let b := buf.get! i
      if b == 32 || b == 9 || b == 10 || b == 13 || b == 35 then break
      i := i + 1
    if i > start then
      tokens := tokens.push (String.fromUTF8! (buf.extract start i))
  if tokens.size < 4 || tokens[0]! != "P6" then
    throw (IO.userError "Invalid P6 PPM header")
  let some w := tokens[1]!.toNat? | throw (IO.userError "Invalid width")
  let some h := tokens[2]!.toNat? | throw (IO.userError "Invalid height")
  let some maxVal := tokens[3]!.toNat? | throw (IO.userError "Invalid maxval")
  if maxVal != 255 then
    throw (IO.userError s!"Unsupported maxval: {maxVal}")
  return (w, h, i + 1)

def main (args : List String) : IO Unit := do
  let some (inputPath : String) := args[0]? | throw (IO.userError "Usage: program <in.ppm> <out.pgm> <w> <h> [workers]")
  let some (outputPath : String) := args[1]? | throw (IO.userError "Missing output path")
  let some outW := args[2]?.bind String.toNat? | throw (IO.userError "Invalid out width")
  let some outH := args[3]?.bind String.toNat? | throw (IO.userError "Invalid out height")

  let raw ← IO.FS.readBinFile inputPath
  let (inW, inH, dataOffset) ← parseP6Header raw
  let inCount := inW * inH
  if raw.size < dataOffset + inCount * 3 then
    throw (IO.userError "Truncated P6 pixel payload")

  let (outBuf, minByte, maxByte, sum) := processImage raw inW inH dataOffset outW outH
  IO.FS.writeBinFile outputPath outBuf

  let mean := Float.ofNat sum / Float.ofNat (outW * outH)
  IO.println s!"dimensions {outW}x{outH} min {minByte} max {maxByte} mean {formatFixed mean 4} sum {sum}"
