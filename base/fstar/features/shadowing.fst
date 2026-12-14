module Shadowing

open FStar.Mul

let parse_digits (raw : string) : int =
  if raw = "42" then 42 else 0

let compute_shadowed () : int =
  let value = "42" in
  let value = parse_digits value in
  let value = value * 2 in
  value

let verify_shadowing () : Lemma (compute_shadowed () == 84) = ()
