module CallTimeChoice (coin, doubleValue, allResults) where

import Control.Search.AllValues (getAllValues)

coin :: Int
coin = 0 ? 1

doubleValue :: Int -> Int
doubleValue x = x + x

-- Call-time choice shares one decision for coin across both uses of x: [0, 2].
allResults :: IO [Int]
allResults = getAllValues (doubleValue coin)

main :: IO ()
main = allResults >>= print
