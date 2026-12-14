module Records (Book (..), summarizeBook) where

{-@ data Book = Book
      { title :: String
      , pages :: Pos
      } @-}
data Book = Book
  { title :: String
  , pages :: Int
  } deriving (Eq, Show)

summarizeBook :: Book -> String
summarizeBook book = title book ++ " (" ++ show (pages book) ++ " pages)"

main :: IO ()
main = putStrLn (summarizeBook (Book { title = "SICP", pages = 657 }))
