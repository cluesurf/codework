-- Uses purescript-exceptions (`Effect.Exception`) for throw and catch.
module Exceptions (parsePositive, safePositive, main) where

import Prelude

import Data.Int (fromString)
import Data.Maybe (Maybe(..))
import Effect (Effect)
import Effect.Console (logShow)
import Effect.Exception (catchException, error, throwException)

parsePositive :: String -> Effect Int
parsePositive text = case fromString text of
  Just n | n > 0 -> pure n
  _ -> throwException (error ("non-positive input: " <> text))

safePositive :: String -> Effect Int
safePositive text = catchException (\_ -> pure 0) (parsePositive text)

main :: Effect Unit
main = do
  a <- safePositive "12"
  b <- safePositive "-4"
  logShow a
  logShow b
