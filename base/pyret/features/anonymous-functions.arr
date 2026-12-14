fun make-adder(step :: Number) -> (Number -> Number):
  lam(x :: Number) -> Number: x + step end
end

add-five = make-adder(5)

check:
  add-five(7) is 12
end
