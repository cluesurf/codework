module LiteralPatterns (httpLabel) where

httpLabel :: Int -> String
httpLabel 200 = "ok"
httpLabel 404 = "not_found"
httpLabel 500 = "server_error"
httpLabel _   = "other"

main :: IO ()
main = do
  putStrLn (httpLabel 200)
  putStrLn (httpLabel 404)
  putStrLn (httpLabel 418)
