{-# LANGUAGE FunctionalDependencies, MultiParamTypeClasses #-}
module FunctionalDependencies (Collection (..), IntList (..)) where

class Collection container element | container -> element where
  firstElement :: container -> element

newtype IntList = IntList [Int]

instance Collection IntList Int where
  firstElement (IntList (headItem : _)) = headItem
  firstElement (IntList []) = 0

main :: IO ()
main = print (firstElement (IntList [8, 9]))
