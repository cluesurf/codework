-- Run property tests with QuickCheck:
--   cabal exec -- runghc property-based-testing.hs
module PropertyBasedTesting (propReverseInvolutive) where

import Test.QuickCheck (maxSuccess, quickCheckWith, stdArgs)

propReverseInvolutive :: [Int] -> Bool
propReverseInvolutive xs = reverse (reverse xs) == xs

main :: IO ()
main = quickCheckWith stdArgs { maxSuccess = 100 } propReverseInvolutive
