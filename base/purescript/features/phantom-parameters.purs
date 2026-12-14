module PhantomParameters (UserTag, OrderTag, TaggedId(..), findUser, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

data UserTag
data OrderTag

newtype TaggedId tag = TaggedId Int

findUser :: TaggedId UserTag -> String
findUser (TaggedId value) = "user#" <> show value

-- Passing (TaggedId 7 :: TaggedId OrderTag) to findUser is a compile error.
main :: Effect Unit
main = do
  let userId :: TaggedId UserTag
      userId = TaggedId 7
  log (findUser userId)
