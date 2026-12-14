structure Job where
  id : String
  timeoutMs : Nat
  deriving Inhabited

inductive Outcome where
  | ok (value : Int)
  | httpError (code : Nat)
  | timeout

structure JobResult where
  id : String
  outcome : Outcome

def hexDigit (n : UInt8) : Char :=
  if n < 10 then Char.ofNat (48 + n.toNat)
  else Char.ofNat (55 + n.toNat)

def percentEncode (s : String) : String := Id.run do
  let bytes := s.toUTF8
  let mut chars : List Char := []
  for i in [0 : bytes.size] do
    let b := bytes.get! i
    let safe := (b >= 65 && b <= 90) || (b >= 97 && b <= 122) ||
                (b >= 48 && b <= 57) || b == 45 || b == 95 || b == 46 || b == 126
    if safe then
      chars := Char.ofNat b.toNat :: chars
    else
      chars := hexDigit (b &&& 0x0F) :: hexDigit (b >>> 4) :: '%' :: chars
  return String.ofList chars.reverse

def padLeftZero (s : String) (width : Nat) : String :=
  if s.length >= width then s
  else String.ofList (List.replicate (width - s.length) '0') ++ s

def formatTimeoutSec (ms : Nat) : String :=
  let secs := ms / 1000
  let rem := ms % 1000
  s!"{secs}.{padLeftZero (toString rem) 3}"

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

def dropTrailingSlash (s : String) : String :=
  let bytes := s.toUTF8
  if bytes.size > 0 && bytes.get! (bytes.size - 1) == 47 then
    String.fromUTF8! (bytes.extract 0 (bytes.size - 1))
  else
    s

def executeJob (baseUrl : String) (job : Job) : IO JobResult := do
  let cleanBase := dropTrailingSlash baseUrl
  let url := s!"{cleanBase}/job/{percentEncode job.id}"
  let timeoutStr := formatTimeoutSec job.timeoutMs
  let child ← IO.Process.spawn {
    cmd := "curl"
    args := #["-sS", "--max-time", timeoutStr, "-w", "\n%{http_code}", url]
    stdout := .piped
    stderr := .piped
  }
  let stdout ← child.stdout.readToEnd
  let _stderr ← child.stderr.readToEnd
  let exitCode ← child.wait
  if exitCode != 0 then
    return { id := job.id, outcome := .timeout }
  let parts := stdout.splitOn "\n"
  let rev := parts.reverse
  match rev with
  | codeStr :: bodyRev =>
    match (trimAscii codeStr).toNat? with
    | some 200 =>
      let body := trimAscii ("\n".intercalate bodyRev.reverse)
      match body.toInt? with
      | some val => return { id := job.id, outcome := .ok val }
      | none => return { id := job.id, outcome := .timeout }
    | some code =>
      if code > 0 then
        return { id := job.id, outcome := .httpError code }
      else
        return { id := job.id, outcome := .timeout }
    | none => return { id := job.id, outcome := .timeout }
  | [] => return { id := job.id, outcome := .timeout }

def runJobs (baseUrl : String) (jobs : Array Job) (concurrency : Nat) : IO (Array JobResult) := do
  let workerCount := min concurrency jobs.size
  let mut buckets : Array (Array Job) := Array.replicate workerCount #[]
  for i in [0 : jobs.size] do
    let b := i % workerCount
    buckets := buckets.set! b (buckets[b]!.push jobs[i]!)

  let mut tasks : Array (Task (Except IO.Error (Array JobResult))) := #[]
  for w in [0 : workerCount] do
    let slice := buckets[w]!
    let t ← IO.asTask (prio := .dedicated) do
      let mut localRes : Array JobResult := #[]
      for job in slice do
        let r ← executeJob baseUrl job
        localRes := localRes.push r
      return localRes
    tasks := tasks.push t

  let mut results : Array JobResult := #[]
  for t in tasks do
    let res ← IO.ofExcept (← IO.wait t)
    for r in res do
      results := results.push r

  return results.qsort fun a b => a.id < b.id
