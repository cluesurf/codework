module Records (Book, formatBook, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

type Book = { title :: String, pages :: Int }

formatBook :: Book -> String
formatBook book = book.title <> " (" <> show book.pages <> " pages)"

main :: Effect Unit
main = log (formatBook { title: "SICP", pages: 657 })
