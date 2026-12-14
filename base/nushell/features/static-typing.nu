# Nushell checks annotated parameter and output types at parse time
# whenever argument types are known statically.
def line-total [unit_price: int, quantity: int]: nothing -> int {
  $unit_price * $quantity
}

print (line-total 15 3)
# Calling `line-total "15" 3` fails before execution with
# `nu::parser::type_mismatch` (expected int, found string).
