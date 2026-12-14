|| Every Miranda function is statically pure with no side effects or mutation
square_sum :: num -> num -> num
square_sum a b = a * a + b * b

|| I/O is restricted to top-level [sys_message] streams, never inside num -> num
result :: num
result = square_sum 3 4
