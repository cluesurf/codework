def oddSquareSum (items : List Nat) : Nat :=
  items.iter
    |>.filter (fun n => n % 2 == 1)
    |>.map (fun n => n * n)
    |>.fold (· + ·) 0

def total : Nat :=
  oddSquareSum [1, 2, 3, 4, 5]
