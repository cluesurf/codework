fun sumEvenRange(start: Int, end: Int, step: Int): Int =
    (start..end step step).sum()

println(sumEvenRange(2, 10, 2))
