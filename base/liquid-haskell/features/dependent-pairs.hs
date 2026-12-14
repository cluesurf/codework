module DependentPairs (SizedVec (..), filterPos) where

{-@ data SizedVec = SizedVec
      { vecLen   :: Nat
      , vecItems :: { v:[Int] | len v == vecLen }
      } @-}
data SizedVec = SizedVec
  { vecLen   :: Int
  , vecItems :: [Int]
  } deriving (Eq, Show)

{-@ filterPos :: xs:[Int] -> SizedVec / [len xs] @-}
filterPos :: [Int] -> SizedVec
filterPos [] = SizedVec 0 []
filterPos (x : xs) =
  let SizedVec k ys = filterPos xs
   in if x > 0
        then SizedVec (k + 1) (x : ys)
        else SizedVec k ys

main :: IO ()
main = do
  print (filterPos [-1, 4, 0, 7])
  print (filterPos [-3])
