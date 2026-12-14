fun factorial(n :: Number) -> Number:
  if n <= 1:
    1
  else:
    n * factorial(n - 1)
  end
end

check:
  num-expt(2, 100) is 1267650600228229401496703205376
  factorial(30) is 265252859812191058636308480000000
end
