{-# LANGUAGE FlexibleInstances #-}
{-# LANGUAGE TypeFamilies #-}

module TypeFamilies (IntArray (..), ElementOf, HasHead (..)) where

newtype IntArray = IntArray [Int]

type family ElementOf c
type instance ElementOf String   = Char
type instance ElementOf IntArray = Int

class HasHead c where
  headItem :: c -> ElementOf c

instance HasHead String where
  headItem (c : _) = c
  headItem []      = '\0'

instance HasHead IntArray where
  headItem (IntArray (x : _)) = x
  headItem (IntArray [])      = 0

main :: IO ()
main = do
  print (headItem "hello")
  print (headItem (IntArray [9, 8]))
