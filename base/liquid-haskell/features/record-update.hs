module RecordUpdate (Profile (..), original, promoted) where

data Profile = Profile
  { name   :: String
  , role   :: String
  , active :: Bool
  } deriving (Eq, Show)

original :: Profile
original = Profile { name = "Ada", role = "member", active = True }

promoted :: Profile
promoted = original { role = "admin" }

main :: IO ()
main = do
  print promoted
  putStrLn (role original)
