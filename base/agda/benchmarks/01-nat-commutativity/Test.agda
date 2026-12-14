module Test where

open import Code

two : Nat
two = suc (suc zero)

three : Nat
three = suc (suc (suc zero))

check-zero-left : zero + three ≡ three
check-zero-left = add-zero-left three

check-zero-right : three + zero ≡ three
check-zero-right = add-zero-right three

check-commutativity : two + three ≡ three + two
check-commutativity = add-commutativity two three
