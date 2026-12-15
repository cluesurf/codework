{` Natural numbers and Martin-Lof equality `}
def Nat : Type ≔ data [ zero. | suc. (_ : Nat) ]

def eq (A : Type) (a : A) : A → Type ≔ data [ rfl. : eq A a a ]

def add (m n : Nat) : Nat ≔ match m [
| zero. ↦ n
| suc. m ↦ suc. (add m n) ]

def add_zero (n : Nat) : eq Nat (add n zero.) n ≔ match n [
| zero. ↦ rfl.
| suc. n ↦ match (add_zero n) [ rfl. ↦ rfl. ] ]

def add_suc (m n : Nat) : eq Nat (add m (suc. n)) (suc. (add m n)) ≔ match m [
| zero. ↦ rfl.
| suc. m ↦ match (add_suc m n) [ rfl. ↦ rfl. ] ]

def add_comm (m n : Nat) : eq Nat (add m n) (add n m) ≔ match m [
| zero. ↦ match (add_zero n) [ rfl. ↦ rfl. ]
| suc. m ↦ match (add_comm m n) [
  | rfl. ↦ match (add_suc n m) [ rfl. ↦ rfl. ] ] ]
