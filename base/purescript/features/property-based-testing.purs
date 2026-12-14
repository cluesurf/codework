-- Uses purescript-quickcheck (`Test.QuickCheck`) with automatic shrinking.
module PropertyBasedTesting (reverseInvolutive, main) where

import Prelude

import Data.Array (reverse)
import Effect (Effect)
import Test.QuickCheck (Result, quickCheck', (===))

reverseInvolutive :: Array Int -> Result
reverseInvolutive xs = reverse (reverse xs) === xs

main :: Effect Unit
main = quickCheck' 100 reverseInvolutive
