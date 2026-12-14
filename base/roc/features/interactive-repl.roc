# Launch the interactive REPL with `roc repl`:
# » x = 21
# » x * 2
# 42 : Num *
module [x, doubled]

x : I64
x = 21

doubled : I64
doubled = x * 2

expect doubled == 42
