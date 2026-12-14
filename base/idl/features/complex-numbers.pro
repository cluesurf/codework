COMPILE_OPT idl2

first = COMPLEX(3.0, 4.0)
second = COMPLEX(1.0, -2.0)

sum_val = first + second
prod_val = first * second
magnitude = ABS(first)

PRINT, sum_val, prod_val, magnitude
END
