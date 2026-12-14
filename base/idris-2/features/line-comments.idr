module LineComments

-- Multiply the given integer by two.
doubleValue : Int -> Int
doubleValue n = 2 * n -- double the input

positiveResult : Int
positiveResult = doubleValue 6

negativeResult : Int
negativeResult = doubleValue (-3)
