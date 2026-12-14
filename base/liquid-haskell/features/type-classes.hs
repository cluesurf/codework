module TypeClasses (Printable (..), formatPair) where

class Printable a where
  render :: a -> String

instance Printable Int where
  render = show

instance Printable Bool where
  render True  = "true"
  render False = "false"

formatPair :: (Printable a, Printable b) => a -> b -> String
formatPair left right = render left ++ ", " ++ render right

main :: IO ()
main = putStrLn (formatPair (7 :: Int) True)
