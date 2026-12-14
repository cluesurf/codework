⍝ Exact suffix ₓ requests exact rationals; floating literals remain inexact
half ← 0.5ₓ
approx ← 3.0

is_half_exact ← •is_exact half
is_approx_exact ← •is_exact approx
sum_exact ← 0.1ₓ + 0.2ₓ

•print [is_half_exact is_approx_exact (sum_exact = 0.3ₓ)]  ⍝ [1 0 1]
