module DeriveMacros (User(..), main) where

import Prelude

import Data.Generic.Rep (class Generic)
import Data.Show.Generic (genericShow)
import Effect (Effect)
import Effect.Console (log, logShow)

data User = User String

derive instance Eq User
derive instance Generic User _

instance Show User where
  show = genericShow

main :: Effect Unit
main = do
  logShow (User "Ada" == User "Ada")
  log (show (User "Ada"))
