module DecreasesClauses

let rec ack (m n : nat) : Tot nat (decreases %[m; n]) =
  if m = 0 then n + 1
  else if n = 0 then ack (m - 1) 1
  else ack (m - 1) (ack m (n - 1))

let verify_ack () : Lemma (ack 2 3 == 9) = ()
