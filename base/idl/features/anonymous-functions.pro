FUNCTION make_adder, step
  COMPILE_OPT idl2
  ok = EXECUTE(`fn = LAMBDA(x: x + ${step})`)
  RETURN, fn
END

add_five = make_adder(5L)
add_ten = make_adder(10L)
PRINT, add_five(7L)
PRINT, add_ten(3L)
END
