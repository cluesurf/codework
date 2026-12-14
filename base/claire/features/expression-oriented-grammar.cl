[parityLabel(n:integer) : string ->
  let label := (if (n mod 2 = 0) "even" else "odd") in
    label]

[main() : void ->
  printf("~A ~A\n", parityLabel(4), parityLabel(7))]
