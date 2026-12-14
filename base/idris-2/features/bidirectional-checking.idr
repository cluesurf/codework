module BidirectionalChecking

applyToTen : (Int -> Int) -> Int
applyToTen transform = transform 10

incremented : Int
incremented = applyToTen (\x => x + 1)

doubled : Int
doubled = applyToTen (\x => x * 2)
