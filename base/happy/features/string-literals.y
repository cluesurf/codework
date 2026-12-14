{
module StringParser where
}
%name parseGreeting
%tokentype { Token }
%error { happyError }
%token go { TokGo }
%%
Start :: { (String, Bool) }
Start : go { let greeting = "Hello, \"world\"\n" in (greeting, last greeting == '\n') }
{
data Token = TokGo

sample :: (String, Bool)
sample = parseGreeting [TokGo]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
