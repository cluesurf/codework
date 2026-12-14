module LineComments (doubleValue) where

-- Double an integer input without altering its sign.
doubleValue :: Int -> Int
doubleValue n = 2 * n -- multiply the input by 2

sampleOutputs :: (Int, Int)
sampleOutputs = (doubleValue 6, doubleValue (-3))
