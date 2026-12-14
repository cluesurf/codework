def Even : Nat -> Type := data [
| evZero. : Even zero.
| evStep. (n : Nat) (p : Even n) : Even (suc. (suc. n))
]

def four : Nat := suc. (suc. (suc. (suc. zero.)))
def fourIsEven : Even four := evStep. _ (evStep. _ evZero.)
