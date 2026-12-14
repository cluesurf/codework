def parityLabel (n : Int) : String :=
  let label :=
    if n % 2 == 0 then "even" else "odd"
  label

#eval (parityLabel 8, parityLabel 7)
