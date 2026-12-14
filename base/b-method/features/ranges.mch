MACHINE SteppedRange
CONSTANTS total
PROPERTIES
  total = SIGMA(x).(x : 2..10 & x mod 2 = 0 | x)
ASSERTIONS
  total = 30
END
