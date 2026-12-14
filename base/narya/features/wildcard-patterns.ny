def Triple (A B C : Type) : Type := data [
| mkTriple. (first : A) (second : B) (third : C)
]

def middle (A B C : Type) (triple : Triple A B C) : B := match triple [
| mkTriple. _ y _ => y
]
