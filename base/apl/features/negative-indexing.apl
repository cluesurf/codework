⍝ Negative take (¯1↑, ¯2↑) extracts elements counted backward from the end.
TailPair ← {
  (⊃ ¯1 ↑ ⍵) (⊃ ¯2 ↑ ⍵)
}

pair ← TailPair 10 20 30 40 50   ⍝ 50 40
