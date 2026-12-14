module NullSafety where

open import Data.Bool using (if_then_else_)
open import Data.Maybe using (Maybe; just; nothing; fromMaybe)
open import Data.String using (String; _==_)

findCity : String → Maybe String
findCity code = if code == "BKY" then just "Berkeley" else nothing

cityOrUnknown : String → String
cityOrUnknown code = fromMaybe "unknown" (findCity code)
