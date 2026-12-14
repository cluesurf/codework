module NominalCompatibility (Account(..), Customer(..), closeAccount, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

newtype Account = Account { id :: Int }
newtype Customer = Customer { id :: Int }

closeAccount :: Account -> String
closeAccount (Account account) = "closed-" <> show account.id

-- closeAccount (Customer { id: 1 }) is rejected at compile time.
main :: Effect Unit
main = log (closeAccount (Account { id: 1 }))
