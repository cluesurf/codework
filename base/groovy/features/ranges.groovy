int sumEvenRange(int start, int end, int step) {
    return (start..end).step(step).sum() as int
}

assert sumEvenRange(2, 10, 2) == 30
println sumEvenRange(2, 10, 2)
