def twoPlusThree : Id Nat (add 2 3) 5 := refl 5

def appendCheck : Id (List Nat)
  (append (cons. 1 (cons. 2 nil.)) (cons. 3 nil.))
  (cons. 1 (cons. 2 (cons. 3 nil.)))
  := refl (cons. 1 (cons. 2 (cons. 3 nil.)))
