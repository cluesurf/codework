import Lean

def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

elab "comptime_fact6" : term =>
  return Lean.mkNatLit (factorial 6)

-- Evaluates `factorial 6` during elaboration and embeds the literal `720` directly.
def factSix : Nat := comptime_fact6

theorem factSixIs720 : factSix = 720 :=
  rfl
