module [line_total]

line_total : I64, I64 -> I64
line_total = |unit_price, quantity|
    unit_price * quantity

# Calling `line_total("15", 3)` fails static type checking before execution.
expect line_total(15, 3) == 45
