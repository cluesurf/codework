module DictionaryPassingGenerics (Showable (..), renderTwice) where

class Showable a where
  showValue :: a -> String

instance Showable Int where
  showValue = show

instance Showable Bool where
  showValue True  = "true"
  showValue False = "false"

-- Compiled once; GHC passes the Showable dictionary at each call site.
renderTwice :: Showable a => a -> String
renderTwice item = showValue item ++ ", " ++ showValue item

main :: IO ()
main = do
  putStrLn (renderTwice (7 :: Int))
  putStrLn (renderTwice True)
