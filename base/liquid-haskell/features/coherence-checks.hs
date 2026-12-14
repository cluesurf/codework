module CoherenceChecks (Summarizable (..), Score (..)) where

class Summarizable a where
  summarize :: a -> String

newtype Score = Score Int
  deriving (Eq, Show)

instance Summarizable Score where
  summarize (Score n) = "score: " ++ show n

-- Declaring a second instance triggers a GHC duplicate-instance error:
-- instance Summarizable Score where
--   summarize (Score n) = "duplicate: " ++ show n

main :: IO ()
main = putStrLn (summarize (Score 10))
