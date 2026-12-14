{-# LANGUAGE FunctionalDependencies #-}
{-# LANGUAGE MultiParamTypeClasses #-}

module FunctionalDependencies (Collection (..), IntList (..)) where

class Collection c e | c -> e where
  firstElement :: c -> e

{-@ data IntList = IntList { unIntList :: { xs:[Int] | len xs > 0 } } @-}
data IntList = IntList [Int]
  deriving (Eq, Show)

instance Collection IntList Int where
  firstElement (IntList (x : _)) = x

-- Rejected statically due to functional dependency c -> e conflict:
-- instance Collection IntList String where
--   firstElement _ = ""

main :: IO ()
main = print (firstElement (IntList [8, 9]))
