open util/integer

pred divides[a, b: Int] {
  a != 0 and rem[b, a] = 0
}

assert checkDivides {
  3.divides[12]
  not 5.divides[12]
}

check checkDivides for 5 Int
