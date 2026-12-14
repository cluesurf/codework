{-# OPTIONS_GHC -Werror=orphans #-}

module OrphanRules (LocalInt (..)) where

-- Implementing external class Show for local type LocalInt compiles cleanly.
newtype LocalInt = LocalInt Int

instance Show LocalInt where
  show (LocalInt n) = "LocalInt(" ++ show n ++ ")"

-- Implementing an external class for an external type fails -Werror=orphans:
-- instance Semigroup Int where
--   (<>) = (+)

main :: IO ()
main = putStrLn (show (LocalInt 7))
