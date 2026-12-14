{-# LANGUAGE TypeFamilies #-}

module AssociatedTypes (Container (..), IntBox (..)) where

class Container c where
  type Item c
  get :: c -> Item c

newtype IntBox = IntBox Int
  deriving (Eq, Show)

instance Container IntBox where
  type Item IntBox = Int
  get (IntBox n) = n

main :: IO ()
main = print (get (IntBox 42))
