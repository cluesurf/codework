import Std.Data.HashMap

def wordFrequencies (bytes : ByteArray) (topN : Nat) : Array (String × Nat) × Nat × Nat := Id.run do
  let len := bytes.size
  let mut counts : Std.HashMap String Nat := {}
  let mut total : Nat := 0
  let mut buf : ByteArray := ByteArray.empty

  for i in [0 : len] do
    let b := bytes.get! i
    if b >= 65 && b <= 90 then
      buf := buf.push (b + 32)
    else if b >= 97 && b <= 122 then
      buf := buf.push b
    else if buf.size > 0 then
      let word := String.fromUTF8! buf
      counts := counts.insert word (counts.getD word 0 + 1)
      total := total + 1
      buf := ByteArray.empty

  if buf.size > 0 then
    let word := String.fromUTF8! buf
    counts := counts.insert word (counts.getD word 0 + 1)
    total := total + 1

  let entries := counts.toArray.qsort fun a b =>
    if a.2 != b.2 then a.2 > b.2 else a.1 < b.1

  let limit := min topN entries.size
  return (entries.extract 0 limit, total, counts.size)

def main (args : List String) : IO Unit := do
  let some (filePath : String) := args[0]? | throw (IO.userError "Usage: program <file> [top_n]")
  let topN := (args[1]?.bind String.toNat?).getD 10
  let bytes ← IO.FS.readBinFile filePath
  let (top, total, unique) := wordFrequencies bytes topN
  for (w, c) in top do
    IO.println s!"{w} {c}"
  IO.println s!"total {total} unique {unique}"
