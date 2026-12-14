module NullSafety where

import Clash.Prelude
import Data.Maybe (fromMaybe)

findCity :: String -> Maybe String
findCity "BKY" = Just "Berkeley"
findCity _     = Nothing

resolveCity :: String -> String
resolveCity code = fromMaybe "unknown" (findCity code)

samples :: (String, String)
samples = (resolveCity "BKY", resolveCity "ZZZ")
