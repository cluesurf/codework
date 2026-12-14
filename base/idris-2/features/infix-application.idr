module InfixApplication

divides : Int -> Int -> Bool
divides a b = mod b a == 0

dividesTwelve : Bool
dividesTwelve = 3 `divides` 12

doesNotDivideTwelve : Bool
doesNotDivideTwelve = 5 `divides` 12
