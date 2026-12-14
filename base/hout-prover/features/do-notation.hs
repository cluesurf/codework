import Text.Read (readMaybe)

parseInt :: String -> Maybe Int
parseInt = readMaybe

addParsed :: String -> String -> Maybe Int
addParsed a b = do
  x <- parseInt a
  y <- parseInt b
  pure (x + y)

main :: IO ()
main = print (addParsed "12" "30", addParsed "12" "bad")
