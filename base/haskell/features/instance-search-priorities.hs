{-# LANGUAGE FlexibleInstances #-}
module InstanceSearchPriorities (Format (..)) where

class Format a where
  formatValue :: a -> String

instance {-# OVERLAPPABLE #-} Format a where
  formatValue _ = "generic"

instance {-# OVERLAPPING #-} Format Int where
  formatValue _ = "int"

main :: IO ()
main = do
  putStrLn (formatValue (42 :: Int))
  putStrLn (formatValue True)
