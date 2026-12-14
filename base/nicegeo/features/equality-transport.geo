def transportVec (n m : Nat) (eq : n = m) (v : Vec Int n) : Vec Int m :=
  transport (fun k => Vec Int k) eq v

theorem transport_refl (n : Nat) (v : Vec Int n) :
  transportVec n n refl v = v
proof
  exact refl
qed
