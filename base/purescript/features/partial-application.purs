module PartialApplication (formatTag, infoLog, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

formatTag :: String -> String -> String
formatTag prefix text = prefix <> text

infoLog :: String -> String
infoLog = formatTag "[info] "

main :: Effect Unit
main = log (infoLog "ready")
