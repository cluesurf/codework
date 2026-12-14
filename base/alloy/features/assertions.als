open util/integer

fun positiveRatio[numerator, denominator: Int]: Int {
  div[numerator, denominator]
}

assert denominatorMustBePositive {
  all numerator, denominator: Int |
    denominator > 0 implies positiveRatio[numerator, denominator] = div[numerator, denominator]
}

check denominatorMustBePositive for 5 Int
