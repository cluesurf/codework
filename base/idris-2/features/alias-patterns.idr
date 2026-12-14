module AliasPatterns

inspect : (Int, Int) -> (Int, (Int, Int))
inspect whole@(x, y) = (x + y, whole)

firstSample : (Int, (Int, Int))
firstSample = inspect (3, 7)

secondSample : (Int, (Int, Int))
secondSample = inspect (0, 5)
