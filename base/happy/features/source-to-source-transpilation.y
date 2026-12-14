{
module GreetTranspiled where
}
%name parseGreet
%tokentype { Token }
%error { happyError }
%token name { TokName $$ }
%%
Message :: { String }
Message : name { greet $1 }
{
data Token = TokName String

-- Happy transpiles this .y grammar into a readable typed Haskell .hs module.
greet :: String -> String
greet name = "Hello, " ++ name ++ "!"

output :: String
output = parseGreet [TokName "Ada"]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
