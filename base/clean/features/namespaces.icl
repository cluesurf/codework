module Main

import qualified Csv
import qualified Tsv

// Each module namespace qualifies its own format function
Start :: (String, String)
Start = ('Csv'.format ["a", "b"], 'Tsv'.format ["a", "b"])
