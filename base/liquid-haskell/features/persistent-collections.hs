module PersistentCollections (deriveVersion) where

import Data.Sequence (Seq, (|>), fromList)

deriveVersion :: Seq Int -> Int -> (Seq Int, Seq Int)
deriveVersion base item = (base, base |> item)

main :: IO ()
main = do
  let base = fromList [1, 2, 3]
  print (deriveVersion base 4)
