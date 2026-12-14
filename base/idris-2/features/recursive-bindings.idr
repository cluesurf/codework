module RecursiveBindings

factorialFive : Nat
factorialFive =
  let factorial : Nat -> Nat
      factorial Z = 1
      factorial (S k) = S k * factorial k
  in factorial 5
