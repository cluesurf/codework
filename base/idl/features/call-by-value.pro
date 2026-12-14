FUNCTION add_ten_locally, amount
  COMPILE_OPT idl2
  amount = amount + 10L
  RETURN, amount
END

; Parenthesizing an argument evaluates an expression, passing a copy by value.
price = 50L
updated = add_ten_locally((price))
PRINT, updated, price
END
