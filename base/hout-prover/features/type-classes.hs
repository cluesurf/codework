class Printable a where
  render :: a -> String

instance Printable Int where
  render = show

instance Printable Bool where
  render True = "true"
  render False = "false"

formatPair :: (Printable a, Printable b) => a -> b -> String
formatPair a b = "(" ++ render a ++ ", " ++ render b ++ ")"

main :: IO ()
main = putStrLn (formatPair (42 :: Int) True)
