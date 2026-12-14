lineTotal :: Int -> Int -> Int
lineTotal unitPrice quantity = unitPrice * quantity

-- Calling lineTotal "15" 3 fails static type checking before execution.
main :: IO ()
main = print (lineTotal 15 3)
