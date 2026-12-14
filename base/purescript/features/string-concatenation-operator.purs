module StringConcatenationOperator (fullName, versionTag, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

first :: String
first = "Ada"

last :: String
last = "Lovelace"

fullName :: String
fullName = first <> " " <> last

versionTag :: String
versionTag = "v" <> "2"

main :: Effect Unit
main = do
  log fullName
  log versionTag
