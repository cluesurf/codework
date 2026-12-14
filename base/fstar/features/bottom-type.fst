module BottomType

open FStar.All

let fail (message : string) : ML empty =
  failwith message

let require_positive (n : int) : ML int =
  if n > 0 then n
  else begin
    match fail "expected a positive integer" with
  end
