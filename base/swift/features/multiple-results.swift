func divmod(_ dividend: Int, _ divisor: Int) -> (quotient: Int, remainder: Int) {
    (dividend / divisor, dividend % divisor)
}

let (quotient, remainder) = divmod(17, 5)
print(quotient, remainder)
