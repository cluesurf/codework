# The built-in @ operator composes two functions right-to-left.
Increment := x -> x + 1:
Square := x -> x * x:

Composed := Square @ Increment:
print(Composed(4)); # 25
