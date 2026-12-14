-- Uses purescript-sequences (`Data.Sequence`) for structural-sharing sequences.
module PersistentCollections (deriveVersion, main) where

import Prelude

import Data.Sequence (Seq)
import Data.Sequence as Seq
import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (logShow)

deriveVersion :: Array Int -> Int -> Tuple (Seq Int) (Seq Int)
deriveVersion initial extra =
  let
    base = Seq.fromFoldable initial
    next = Seq.snoc base extra
  in
    Tuple base next

main :: Effect Unit
main = logShow (deriveVersion [ 1, 2, 3 ] 4)
