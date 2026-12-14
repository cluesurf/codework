def doubled : Nat :=
  let value : String := "42" in
  let value : Nat := parseNat value in
  let value : Nat := mul value 2 in
  value
