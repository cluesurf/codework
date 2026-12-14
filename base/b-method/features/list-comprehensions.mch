MACHINE EvenSquares
CONSTANTS evens, evenSquares
PROPERTIES
  evens = { k | k : 1..10 & k mod 2 = 0 } &
  evenSquares = %i.(i : 1..5 | (2 * i) * (2 * i))
ASSERTIONS
  evenSquares = [4, 16, 36, 64, 100]
END
