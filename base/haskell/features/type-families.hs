{-# LANGUAGE FlexibleInstances, TypeFamilies #-}
module TypeFamilies (HasHead (..), IntArray (..)) where

import Data.Kind (Type)

newtype IntArray = IntArray [Int]

class HasHead container where
  type ElementOf container :: Type
  headItem :: container -> ElementOf container

instance HasHead String where
  type ElementOf String = Char
  headItem (first : _) = first
  headItem [] = '\0'

instance HasHead IntArray where
  type ElementOf IntArray = Int
  headItem (IntArray (first : _)) = first
  headItem (IntArray []) = 0

main :: IO ()
main = do
  print (headItem "hello")
  print (headItem (IntArray [9, 8]))
