fun apply-twice(f :: (Number -> Number), value :: Number) -> Number:
  f(f(value))
where:
  apply-twice(lam(x): x + 3 end, 4) is 10
end
