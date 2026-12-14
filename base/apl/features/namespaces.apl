⍝ Named :Namespace blocks isolate identically named functions cleanly.
:Namespace csv
  Format ← {1 ↓ ⊃ ,/ ',',¨ ⍵}
:EndNamespace

:Namespace tsv
  Format ← {1 ↓ ⊃ ,/ (⎕UCS 9),¨ ⍵}
:EndNamespace

row ← 'a' 'b'
csvLine ← csv.Format row   ⍝ 'a,b'
tsvLine ← tsv.Format row   ⍝ 'a', (⎕UCS 9), 'b'
