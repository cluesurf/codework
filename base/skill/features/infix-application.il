; Define divides and evaluate infix modulo arithmetic in SKILL
procedure(divides(a b)
  mod(b a) == 0
)

printf("%L\n" divides(3 12))
printf("%L\n" (12 % 3 == 0))
