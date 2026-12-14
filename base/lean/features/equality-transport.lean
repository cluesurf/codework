inductive Vec (α : Type) : Nat → Type where
  | nil : Vec α 0
  | cons : α → Vec α n → Vec α (n + 1)

def transport {α : Type} {n m : Nat} (h : n = m) (v : Vec α n) : Vec α m :=
  h ▸ v

def sample : Vec Int (2 + 1) :=
  .cons 1 (.cons 2 (.cons 3 .nil))

def castSample : Vec Int 3 :=
  transport (by decide : 2 + 1 = 3) sample

theorem transportRefl (v : Vec Int n) : transport rfl v = v :=
  rfl
