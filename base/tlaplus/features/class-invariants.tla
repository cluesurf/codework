---- MODULE AccountInvariant ----
EXTENDS Integers
VARIABLE balance

Init == balance = 0
Deposit(n) == n >= 0 /\ balance' = balance + n
Withdraw(n) == n >= 0 /\ n <= balance /\ balance' = balance - n
Next == \E n \in 1..50 : Deposit(n) \/ Withdraw(n)

AccountInv == balance >= 0
====
