middle :: (a, b, c) -> b
middle (_, y, _) = y

main :: IO ()
main = print (middle (1 :: Int, "center", True))
