def multiplyMatrices (n : Nat) (a b : FloatArray) : FloatArray := Id.run do
  let count := n * n
  let mut c := FloatArray.mk (Array.replicate count 0.0)
  for i in [0 : n] do
    let iRow := i * n
    for k in [0 : n] do
      let aik := a.get! (iRow + k)
      let kRow := k * n
      for j in [0 : n] do
        let idx := iRow + j
        c := c.set! idx (c.get! idx + aik * b.get! (kRow + j))
  return c

def matrixStats (n : Nat) (c : FloatArray) : Float × Float × Float × Float × Float := Id.run do
  let count := n * n
  let mut trace : Float := 0.0
  for i in [0 : n] do
    trace := trace + c.get! (i * n + i)
  let mut sum : Float := 0.0
  for i in [0 : count] do
    sum := sum + c.get! i
  let mid := n / 2
  return (trace, sum, c.get! 0, c.get! (mid * n + mid), c.get! (count - 1))

def pow10Nat : Nat → Nat
  | 0 => 1
  | n + 1 => 10 * pow10Nat n

def parseFloat? (s : String) : Option Float := Id.run do
  let bytes := s.toUTF8
  let len := bytes.size
  if len == 0 then return none
  let mut idx := 0
  let mut neg := false
  if bytes.get! 0 == 45 then -- '-'
    neg := true
    idx := 1
  if idx >= len then return none
  let mut intPart : Float := 0.0
  let mut hasInt := false
  while idx < len do
    let b := bytes.get! idx
    if b >= 48 && b <= 57 then
      hasInt := true
      intPart := intPart * 10.0 + Float.ofNat (b - 48).toNat
      idx := idx + 1
    else
      break
  if !hasInt then return none
  let mut fracPart : Float := 0.0
  let mut fracDiv : Float := 1.0
  if idx < len && bytes.get! idx == 46 then -- '.'
    idx := idx + 1
    let mut hasFrac := false
    while idx < len do
      let b := bytes.get! idx
      if b >= 48 && b <= 57 then
        hasFrac := true
        fracPart := fracPart * 10.0 + Float.ofNat (b - 48).toNat
        fracDiv := fracDiv * 10.0
        idx := idx + 1
      else
        return none
    if !hasFrac then return none
  if idx != len then return none
  let val := intPart + fracPart / fracDiv
  return some (if neg then -val else val)

def padLeftZero (s : String) (width : Nat) : String :=
  if s.length >= width then s
  else String.ofList (List.replicate (width - s.length) '0') ++ s

def formatFixed (x : Float) (decimals : Nat) : String :=
  let scaleNat := pow10Nat decimals
  let scale := Float.ofNat scaleNat
  let neg := x < 0.0
  let absX := if neg then -x else x
  let scaled := (Float.floor (absX * scale + 0.5)).toUInt64.toNat
  let intPart := scaled / scaleNat
  let fracPart := scaled % scaleNat
  let sign := if neg && scaled != 0 then "-" else ""
  s!"{sign}{intPart}.{padLeftZero (toString fracPart) decimals}"

def splitWhitespace (s : String) : Array String := Id.run do
  let bytes := s.toUTF8
  let len := bytes.size
  let mut out : Array String := #[]
  let mut i := 0
  while i < len do
    while i < len do
      let b := bytes.get! i
      if b == 32 || b == 9 || b == 10 || b == 13 then
        i := i + 1
      else
        break
    let start := i
    while i < len do
      let b := bytes.get! i
      if b == 32 || b == 9 || b == 10 || b == 13 then
        break
      i := i + 1
    if i > start then
      out := out.push (String.fromUTF8! (bytes.extract start i))
  return out

def main (args : List String) : IO Unit := do
  let some (filePath : String) := args[0]? | throw (IO.userError "Usage: program <matrix_file>")
  let content ← IO.FS.readFile filePath
  let tokens := splitWhitespace content
  let some nTok := tokens[0]? | throw (IO.userError "Empty matrix file")
  let some n := nTok.toNat? | throw (IO.userError "Invalid matrix size")
  let count := n * n

  let mut a := FloatArray.emptyWithCapacity count
  for i in [0 : count] do
    let some v := parseFloat? tokens[1 + i]! | throw (IO.userError "Invalid float in A")
    a := a.push v

  let mut b := FloatArray.emptyWithCapacity count
  for i in [0 : count] do
    let some v := parseFloat? tokens[1 + count + i]! | throw (IO.userError "Invalid float in B")
    b := b.push v

  let c := multiplyMatrices n a b
  let (trace, sum, c00, cmid, clast) := matrixStats n c

  IO.println s!"size {n}"
  IO.println s!"trace {formatFixed trace 6}"
  IO.println s!"sum {formatFixed sum 6}"
  IO.println s!"corners {formatFixed c00 6} {formatFixed cmid 6} {formatFixed clast 6}"
