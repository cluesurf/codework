module OpaqueAliases (Token, issueToken, tokenPrefix) where

-- Exporting Token without its constructor keeps the String representation opaque.
newtype Token = Token String
  deriving (Eq, Show)

issueToken :: String -> Token
issueToken = Token

tokenPrefix :: Token -> String
tokenPrefix (Token raw) = take 3 raw

-- Outside callers cannot pass a raw String where Token is required:
-- tokenPrefix "abc123" -- Type error: couldn't match [Char] with Token

main :: IO ()
main = putStrLn (tokenPrefix (issueToken "abc123"))
