{
module Main where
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

-- Build native binary: happy Hello.y && ghc -O2 Hello.hs -o hello
main :: IO ()
main = putStrLn (parseHello [TokName "Ada"])

happyError :: [Token] -> a
happyError _ = error "parse error"
}
