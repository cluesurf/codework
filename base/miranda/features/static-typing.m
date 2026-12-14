|| Explicit static type signatures are checked before evaluation
line_total :: num -> num -> num
line_total unit_price quantity = unit_price * quantity

total :: num
total = line_total 15 3
