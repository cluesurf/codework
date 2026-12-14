// Logical && and || skip evaluating the right operand once the left decides the result.
#SafeDivides: {
	divisor:  int
	dividend: int
	result:   divisor != 0 && mod(dividend, divisor) == 0
}

zeroSafe: (#SafeDivides & {divisor: 0, dividend: 10}).result // false (no divide-by-zero)
exactDiv: (#SafeDivides & {divisor: 5, dividend: 10}).result // true
shortOr:  true || (div(1, 0) == 0)                           // true
