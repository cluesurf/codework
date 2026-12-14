module ExponentiationOperator exposing (negatedBase, negatedPower, powerOfThree, rightAssociative)


-- `^` is right-associative in Elm (`infix right 8 (^)`): 2 ^ (3 ^ 2) == 512.
rightAssociative : Int
rightAssociative =
    2 ^ 3 ^ 2


powerOfThree : Int
powerOfThree =
    3 ^ 4


negatedBase : Int
negatedBase =
    (-2) ^ 2


negatedPower : Int
negatedPower =
    -(2 ^ 2)
