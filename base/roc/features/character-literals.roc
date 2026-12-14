module [letter, omega, code_point]

# Single-quoted character literals evaluate directly to Unicode scalar values.
letter : U32
letter = 'A'

omega : U32
omega = 'Ω'

code_point : U32 -> U32
code_point = |scalar| scalar

expect code_point(letter) == 65
expect code_point(omega) == 937
