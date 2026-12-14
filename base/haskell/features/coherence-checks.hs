module CoherenceChecks (Score (..), Summarizable (..)) where

newtype Score = Score Int

class Summarizable a where
  summarize :: a -> String

instance Summarizable Score where
  summarize (Score value) = "score: " ++ show value

-- A second instance for Score is rejected by GHC coherence checking:
-- instance Summarizable Score where
--   summarize (Score value) = "alt: " ++ show value

main :: IO ()
main = putStrLn (summarize (Score 10))
