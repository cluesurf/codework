module Main

import StdEnv

:: Book = { title :: String, pages :: Int }

summary :: Book -> String
summary book = book.title +++ " (" +++ toString book.pages +++ " pages)"

Start :: String
Start = summary { title = "SICP", pages = 657 }
