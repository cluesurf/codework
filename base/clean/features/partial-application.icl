module Main

import StdEnv

formatTag :: String String -> String
formatTag prefix text = prefix +++ text

infoLog :: String -> String
infoLog = formatTag "[info] "

Start :: String
Start = infoLog "ready"
