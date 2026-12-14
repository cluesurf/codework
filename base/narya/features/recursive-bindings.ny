def factorial (n : Nat) : Nat := match n [
| zero. => 1
| suc. k => mul (suc. k) (factorial k)
]

def fact5 : Nat := factorial 5 -- 120
