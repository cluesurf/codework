module PersistentCollections (deriveVersion) where

import Data.Foldable (toList)
import Data.Sequence (Seq, (|>))
import qualified Data.Sequence as Seq

deriveVersion :: Seq Int -> Int -> ([Int], [Int])
deriveVersion base value =
  let next = base |> value
   in (toList base, toList next)

main :: IO ()
main = print (deriveVersion (Seq.fromList [1, 2, 3]) 4)
