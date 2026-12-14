def Stream (A : Type) : Type := codata [
| x .head : A
| x .tail : Stream A
]

def nats_from (n : Nat) : Stream Nat := [
| .head => n
| .tail => nats_from (suc. n)
]
