module DeriveMacros (User (..)) where

newtype User = User String
  deriving (Eq, Show)

main :: IO ()
main = do
  print (User "Ada" == User "Ada")
  putStrLn (show (User "Ada"))
