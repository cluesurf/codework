module Auth exposing (Token, issueToken, sample, tokenPrefix)


-- Exposing `Token` without `(..)` hides the constructor outside `Auth`.
type Token
    = Token String


issueToken : String -> Token
issueToken raw =
    Token raw


tokenPrefix : Token -> String
tokenPrefix (Token raw) =
    String.left 3 raw


sample : String
sample =
    tokenPrefix (issueToken "abc123")


-- Outside `Auth`, `tokenPrefix "abc123"` fails with a type mismatch error.
