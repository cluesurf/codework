Literate Happy (.ly) extracts only lines prefixed with `>`.

> {
> module GreetParser where
> }
> %name parseGreet
> %tokentype { Token }
> %error { happyError }
> %token name { TokName $$ }
> %%
> Greeting :: { String }
> Greeting : name { greet $1 }
> {
> data Token = TokName String
> greet :: String -> String
> greet name = "Hello, " ++ name ++ "!"
> sample :: String
> sample = parseGreet [TokName "Ada"]
> happyError :: [Token] -> a
> happyError _ = error "parse error"
> }
