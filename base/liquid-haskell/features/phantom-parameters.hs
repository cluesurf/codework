module PhantomParameters (UserTag, OrderTag, TaggedId (..), findUser) where

data UserTag
data OrderTag

newtype TaggedId tag = TaggedId { rawId :: Int }
  deriving (Eq, Show)

findUser :: TaggedId UserTag -> String
findUser (TaggedId n) = "user#" ++ show n

-- Rejected at compile time because OrderTag /= UserTag:
-- badCall = findUser (TaggedId 7 :: TaggedId OrderTag)

main :: IO ()
main = putStrLn (findUser (TaggedId 7 :: TaggedId UserTag))
