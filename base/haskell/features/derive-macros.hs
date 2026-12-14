module DeriveMacros (User (..)) where

newtype User = User { userName :: String }
  deriving (Eq, Show)

main :: IO ()
main = do
  let ada = User "Ada"
  print (ada == User "Ada")
  print ada
