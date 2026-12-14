module PhantomParameters (UserTag, OrderTag, TaggedId (..), findUser) where

data UserTag
data OrderTag

newtype TaggedId tag = TaggedId Int
  deriving (Eq, Show)

findUser :: TaggedId UserTag -> String
findUser (TaggedId value) = "user#" ++ show value

main :: IO ()
main = putStrLn (findUser (TaggedId 7 :: TaggedId UserTag))
