module Records (Book (..), summary) where

data Book = Book
  { title :: String
  , pages :: Int
  } deriving (Eq, Show)

summary :: Book -> String
summary book = title book ++ " (" ++ show (pages book) ++ " pages)"

main :: IO ()
main = putStrLn (summary (Book { title = "SICP", pages = 657 }))
