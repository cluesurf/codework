module ResultTypes (parsePort) where

import Text.Read (readMaybe)

{-@ type ValidPort = { p:Int | 1 <= p && p <= 65535 } @-}

{-@ parsePort :: String -> Either String ValidPort @-}
parsePort :: String -> Either String Int
parsePort text =
  case readMaybe text of
    Nothing                                -> Left "invalid port"
    Just port | port < 1 || port > 65535   -> Left "out of range"
    Just port                              -> Right port

main :: IO ()
main = do
  print (parsePort "8080")
  print (parsePort "0")
  print (parsePort "abc")
