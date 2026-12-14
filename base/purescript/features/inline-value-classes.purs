module InlineValueClasses (UserId(..), isAdmin, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

-- PureScript newtypes compile to unboxed bare values at runtime.
newtype UserId = UserId Int

isAdmin :: UserId -> Boolean
isAdmin (UserId raw) = raw == 1

-- isAdmin 1 is rejected at compile time due to type mismatch.
main :: Effect Unit
main = logShow (isAdmin (UserId 1))
