inductive BinOp where
  | add | sub | mul | div

inductive Expr where
  | num (value : Float)
  | var (name : String)
  | neg (expr : Expr)
  | bin (op : BinOp) (left right : Expr)
  | letE (name : String) (value body : Expr)
  | call (name : String) (args : Array Expr)
  deriving Inhabited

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

def isIdent (s : String) : Bool := Id.run do
  let bytes := s.toUTF8
  if bytes.size == 0 then return false
  let b0 := bytes.get! 0
  let ok0 := (b0 >= 65 && b0 <= 90) || (b0 >= 97 && b0 <= 122) || b0 == 95
  if !ok0 then return false
  for i in [1 : bytes.size] do
    let b := bytes.get! i
    let ok := (b >= 65 && b <= 90) || (b >= 97 && b <= 122) || (b >= 48 && b <= 57) || b == 95
    if !ok then return false
  return true

def parseFloat? (s : String) : Option Float := Id.run do
  let bytes := s.toUTF8
  let len := bytes.size
  if len == 0 then return none
  let mut idx := 0
  let mut neg := false
  if bytes.get! 0 == 45 then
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
  if idx < len && bytes.get! idx == 46 then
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

def tokenize (line : String) : Array String := Id.run do
  let bytes := line.toUTF8
  let len := bytes.size
  let mut tokens : Array String := #[]
  let mut i := 0
  while i < len do
    let b := bytes.get! i
    if b == 32 || b == 9 || b == 10 || b == 13 then
      i := i + 1
    else if b == 40 then -- '('
      tokens := tokens.push "("
      i := i + 1
    else if b == 41 then -- ')'
      tokens := tokens.push ")"
      i := i + 1
    else
      let start := i
      while i < len do
        let c := bytes.get! i
        if c == 32 || c == 9 || c == 10 || c == 13 || c == 40 || c == 41 then
          break
        i := i + 1
      tokens := tokens.push (String.fromUTF8! (bytes.extract start i))
  return tokens

partial def parseExpr (tokens : Array String) (pos : Nat) : Except String (Expr × Nat) := do
  if pos >= tokens.size then
    throw "syntax_error"
  let tok := tokens[pos]!
  let pos := pos + 1
  if tok == ")" then
    throw "syntax_error"
  if tok != "(" then
    match parseFloat? tok with
    | some v => return (.num v, pos)
    | none =>
      if isIdent tok then return (.var tok, pos)
      else throw "syntax_error"
  if pos >= tokens.size || tokens[pos]! == ")" then
    throw "syntax_error"
  let head := tokens[pos]!
  let mut pos := pos + 1
  if head == "let" then
    if pos >= tokens.size then throw "syntax_error"
    let name := tokens[pos]!
    if !isIdent name then throw "syntax_error"
    pos := pos + 1
    let (valExpr, pos1) ← parseExpr tokens pos
    let (bodyExpr, pos2) ← parseExpr tokens pos1
    if pos2 >= tokens.size || tokens[pos2]! != ")" then
      throw "syntax_error"
    return (.letE name valExpr bodyExpr, pos2 + 1)
  if head == "call" then
    if pos >= tokens.size then throw "syntax_error"
    let name := tokens[pos]!
    if !isIdent name then throw "syntax_error"
    pos := pos + 1
    let mut args : Array Expr := #[]
    while pos < tokens.size && tokens[pos]! != ")" do
      let (arg, nextPos) ← parseExpr tokens pos
      args := args.push arg
      pos := nextPos
    if pos >= tokens.size || tokens[pos]! != ")" then
      throw "syntax_error"
    return (.call name args, pos + 1)
  if head == "neg" || head == "+" || head == "-" || head == "*" || head == "/" then
    let mut args : Array Expr := #[]
    while pos < tokens.size && tokens[pos]! != ")" do
      let (arg, nextPos) ← parseExpr tokens pos
      args := args.push arg
      pos := nextPos
    if pos >= tokens.size || tokens[pos]! != ")" then
      throw "syntax_error"
    pos := pos + 1
    if head == "neg" then
      if args.size != 1 then throw "arity_mismatch"
      return (.neg args[0]!, pos)
    if args.size != 2 then throw "arity_mismatch"
    let op := match head with
      | "+" => BinOp.add
      | "-" => BinOp.sub
      | "*" => BinOp.mul
      | _ => BinOp.div
    return (.bin op args[0]! args[1]!, pos)
  throw "syntax_error"

def parseLine (line : String) : Except String Expr := do
  let tokens := tokenize line
  let (expr, pos) ← parseExpr tokens 0
  if pos != tokens.size then
    throw "syntax_error"
  return expr

def lookupEnv (env : List (String × Float)) (name : String) : Option Float :=
  match env with
  | [] => none
  | (k, v) :: rest => if k == name then some v else lookupEnv rest name

def isFinite (x : Float) : Bool :=
  !(x.isNaN || x.isInf)

partial def evalExpr (expr : Expr) (env : List (String × Float)) : Except String Float := do
  match expr with
  | .num v => return v
  | .var name =>
    match lookupEnv env name with
    | some v => return v
    | none => throw "unbound_variable"
  | .neg inner =>
    let v ← evalExpr inner env
    return -v
  | .bin op left right =>
    let l ← evalExpr left env
    let r ← evalExpr right env
    let out ← match op with
      | .add => pure (l + r)
      | .sub => pure (l - r)
      | .mul => pure (l * r)
      | .div =>
        if r == 0.0 then throw "division_by_zero"
        else pure (l / r)
    if !isFinite out then throw "division_by_zero"
    return out
  | .letE name value body =>
    let v ← evalExpr value env
    evalExpr body ((name, v) :: env)
  | .call name args =>
    let expectedArity ← match name with
      | "abs" => pure 1
      | "min" => pure 2
      | "max" => pure 2
      | "pow" => pure 2
      | "clamp" => pure 3
      | _ => throw "unknown_function"
    if args.size != expectedArity then
      throw "arity_mismatch"
    let mut vals : Array Float := #[]
    for a in args do
      let v ← evalExpr a env
      vals := vals.push v
    let out := match name with
      | "abs" => Float.abs vals[0]!
      | "min" => if vals[0]! < vals[1]! then vals[0]! else vals[1]!
      | "max" => if vals[0]! > vals[1]! then vals[0]! else vals[1]!
      | "pow" => Float.pow vals[0]! vals[1]!
      | _ =>
        let lo := vals[1]!
        let hi := vals[2]!
        let v := vals[0]!
        let clampedLo := if v < lo then lo else v
        if clampedLo > hi then hi else clampedLo
    if !isFinite out then throw "division_by_zero"
    return out

def evaluate (line : String) : Except String Float :=
  parseLine line >>= fun e => evalExpr e []

def trimAscii (s : String) : String := Id.run do
  let bytes := s.toUTF8
  let mut start := 0
  let mut stop := bytes.size
  while start < stop do
    let b := bytes.get! start
    if b == 32 || b == 9 || b == 10 || b == 13 then start := start + 1 else break
  while stop > start do
    let b := bytes.get! (stop - 1)
    if b == 32 || b == 9 || b == 10 || b == 13 then stop := stop - 1 else break
  return String.fromUTF8! (bytes.extract start stop)

def main (args : List String) : IO Unit := do
  let some (filePath : String) := args[0]? | throw (IO.userError "Usage: program <expressions_file>")
  let content ← IO.FS.readFile filePath
  for raw in content.splitOn "\n" do
    let line := trimAscii raw
    if line.isEmpty || line.startsWith "#" then
      continue
    match evaluate line with
    | .ok val =>
      let normalized := if Float.abs val < 1e-12 then 0.0 else val
      IO.println s!"ok {formatFixed normalized 6}"
    | .error code =>
      IO.println s!"error {code}"
