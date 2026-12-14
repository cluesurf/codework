module Records where

import Clash.Prelude
import qualified Prelude as P

data Book = Book
  { title :: String
  , pages :: Int
  }

formatBook :: Book -> String
formatBook book =
  title book P.++ " (" P.++ show (pages book) P.++ " pages)"

summary :: String
summary = formatBook (Book { title = "SICP", pages = 657 })
