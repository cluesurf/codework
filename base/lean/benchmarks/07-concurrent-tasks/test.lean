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

def splitWhitespace (s : String) : Array String := Id.run do
  let bytes := s.toUTF8
  let len := bytes.size
  let mut out : Array String := #[]
  let mut i := 0
  while i < len do
    while i < len do
      let b := bytes.get! i
      if b == 32 || b == 9 || b == 10 || b == 13 then i := i + 1 else break
    let start := i
    while i < len do
      let b := bytes.get! i
      if b == 32 || b == 9 || b == 10 || b == 13 then break
      i := i + 1
    if i > start then
      out := out.push (String.fromUTF8! (bytes.extract start i))
  return out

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

def main (args : List String) : IO Unit := do
  let some (baseUrl : String) := args[0]? | throw (IO.userError "Usage: program <base_url> <jobs_file> <concurrency>")
  let some (jobsPath : String) := args[1]? | throw (IO.userError "Usage: program <base_url> <jobs_file> <concurrency>")
  let concurrency := max 1 ((args[2]?.bind String.toNat?).getD 4)

  let content ← IO.FS.readFile jobsPath
  let mut jobs : Array Job := #[]
  for raw in content.splitOn "\n" do
    let line := trimAscii raw
    if line.isEmpty || line.startsWith "#" then
      continue
    let parts := splitWhitespace line
    if parts.size >= 2 then
      if let some t := parts[1]!.toNat? then
        jobs := jobs.push { id := parts[0]!, timeoutMs := t }

  let results ← runJobs baseUrl jobs concurrency

  let mut completed : Nat := 0
  let mut failed : Nat := 0
  let mut checksum : Int := 0

  for r in results do
    match r.outcome with
    | .ok val =>
      completed := completed + 1
      checksum := checksum + val
      IO.println s!"{r.id} ok {val}"
    | .httpError code =>
      failed := failed + 1
      IO.println s!"{r.id} http_error {code}"
    | .timeout =>
      failed := failed + 1
      IO.println s!"{r.id} timeout"

  IO.println s!"completed {completed} failed {failed} checksum {checksum}"
