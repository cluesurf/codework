module StringConcatenationOperator (fullName, versionTag) where

firstName :: String
firstName = "Ada"

lastName :: String
lastName = "Lovelace"

fullName :: String
fullName = firstName ++ " " ++ lastName

versionTag :: String
versionTag = "v" ++ "2"

main :: IO ()
main = do
  putStrLn fullName
  putStrLn versionTag
