module StringLiterals (greeting, greetingLength, endsWithNewline) where

greeting :: String
greeting = "Hello, \"world\"\n"

greetingLength :: Int
greetingLength = length greeting

endsWithNewline :: Bool
endsWithNewline = last greeting == '\n'
