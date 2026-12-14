module [positive_ratio]

positive_ratio : I64, I64 -> I64
positive_ratio = |numerator, denominator|
    expect denominator > 0
    numerator // denominator

expect positive_ratio(10, 2) == 5
