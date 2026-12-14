module PartialApplication where

import Clash.Prelude
import qualified Prelude as P

formatTag :: String -> String -> String
formatTag prefix text = prefix P.++ text

infoLog :: String -> String
infoLog = formatTag "[info] "

message :: String
message = infoLog "ready"
