{
-- Cabal package hello-demo declares `build-tool-depends: happy:happy`
-- and builds this grammar automatically via `cabal build`.
module HelloDemo.Parser (parseHello, Token(..)) where
}
%name parseHello
%tokentype { Token }
%error { happyError }
%token name { TokName $$ }
%%
Greeting :: { String }
Greeting : name { "Hello, " ++ $1 ++ "!" }
{
data Token = TokName String

happyError :: [Token] -> a
happyError _ = error "parse error"
}
