-- Structurally bounded packet filter over at most 8 header bytes is accepted as total.
def scanHeader (header : Array UInt8) (hSize : 8 ≤ header.size) : UInt8 :=
  let rec loop : (remaining : Nat) → (hRem : remaining ≤ 8) → UInt8 → UInt8
    | 0, _, acc => acc
    | k + 1, hRem, acc =>
      let idx := 7 - k
      let byte := header[idx]'(by omega)
      loop k (by omega) (acc ^^^ byte)
  loop 8 (Nat.le_refl 8) 0

-- An unbounded `while x != 0` loop is rejected by Lean's termination checker unless marked `partial`.
def sampleChecksum : UInt8 :=
  scanHeader #[1, 2, 3, 4, 5, 6, 7, 8] (by decide)
