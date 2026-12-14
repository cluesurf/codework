open util/integer

fun evenSquares: Int -> Int {
  { n: Int, sq: Int | n >= 1 and n <= 10 and rem[n, 2] = 0 and sq = mul[n, n] }
}

assert fiveEvenSquares {
  #(Int.evenSquares) = 5
  evenSquares[2] = 4
  evenSquares[10] = 100
}

check fiveEvenSquares for 8 Int
