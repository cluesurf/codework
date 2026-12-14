module Records (Book (..), sicp, formatSummary) where

data Book = Book
  { title :: String
  , pages :: Int
  } deriving (Eq, Show)

sicp :: Book
sicp = Book { title = "SICP", pages = 657 }

formatSummary :: Book -> String
formatSummary book = title book ++ " (" ++ show (pages book) ++ " pages)"
