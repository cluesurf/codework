module PureNormalize (normalizeName) where

import Prelude

import Data.String (toLower, trim)

-- Without Effect in the return type, PureScript provides no ambient clock,
-- filesystem, or environment primitives inside normalizeName.
normalizeName :: String -> String
normalizeName input = toLower (trim input)
