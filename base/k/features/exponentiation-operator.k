/ In ngn/k, `^` is power and strict right-to-left parsing makes it right-associative.
tower:2^3^2     / 512 (2 ^ (3 ^ 2))
simple:3^4      / 81
negated:-2^2    / -4  (-(2 ^ 2))
squared:(-2)^2  / 4
(tower;simple;negated;squared)
