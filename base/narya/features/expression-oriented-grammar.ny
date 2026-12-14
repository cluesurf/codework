def parityLabel (n : Nat) : String :=
  let label : String := match isEven n [
  | true. => "even"
  | false. => "odd"
  ] in
  label
