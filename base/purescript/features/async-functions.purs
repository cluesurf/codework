-- Uses purescript-aff (`Effect.Aff`) for non-blocking async computations.
module AsyncFunctions (fetchGreeting, main) where

import Prelude

import Effect (Effect)
import Effect.Aff (Aff, Milliseconds(..), delay, launchAff_)
import Effect.Class (liftEffect)
import Effect.Console (log)

fetchGreeting :: String -> Aff String
fetchGreeting name = do
  delay (Milliseconds 10.0)
  pure ("Hello, " <> name <> "!")

main :: Effect Unit
main = launchAff_ do
  message <- fetchGreeting "Ada"
  liftEffect (log message)
