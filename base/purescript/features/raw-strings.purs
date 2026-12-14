module RawStrings (rawPath, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

-- Triple-quoted strings in PureScript keep backslashes verbatim.
rawPath :: String
rawPath = """C:\users\ada\notes.txt"""

main :: Effect Unit
main = log rawPath
