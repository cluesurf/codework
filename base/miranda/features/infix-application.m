|| Prefix any binary function with $ to apply it in infix position
divides :: num -> num -> bool
divides a b = b mod a = 0

is_factor :: bool
is_factor = 3 $divides 12
