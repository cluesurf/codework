{-# LANGUAGE TypeFamilies #-}
module AssociatedTypes (Container (..), IntBox (..)) where

class Container c where
  type Item c
  getItem :: c -> Item c

newtype IntBox = IntBox Int
  deriving (Eq, Show)

instance Container IntBox where
  type Item IntBox = Int
  getItem (IntBox value) = value

main :: IO ()
main = print (getItem (IntBox 42))
