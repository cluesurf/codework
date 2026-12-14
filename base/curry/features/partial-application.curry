module PartialApplication (formatTag, infoLog) where

formatTag :: String -> String -> String
formatTag prefix text = prefix ++ text

infoLog :: String -> String
infoLog = formatTag "[info] "

main :: IO ()
main = putStrLn (infoLog "ready")
