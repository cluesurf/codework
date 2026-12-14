def parityLabel (n : Int) : String :=
  let label : String :=
    if n % 2 = 0 then "even" else "odd"
  label

#eval parityLabel 4
