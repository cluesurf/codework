module PropertyBasedTesting where

import Clash.Prelude
import qualified Prelude as P
import Test.QuickCheck (Property, maxSuccess, quickCheckWith, stdArgs, (===))

prop_reverseInvolutive :: [Int] -> Property
prop_reverseInvolutive xs = P.reverse (P.reverse xs) === xs

main :: IO ()
main = quickCheckWith stdArgs { maxSuccess = 100 } prop_reverseInvolutive
