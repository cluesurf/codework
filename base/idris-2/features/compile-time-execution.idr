module CompileTimeExecution

factorial : Nat -> Nat
factorial Z = 1
factorial (S k) = S k * factorial k

fact6 : Nat
fact6 = factorial 6

fact6Check : fact6 = 720
fact6Check = Refl
