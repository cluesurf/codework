{
module GenericParser where
}
%name parseFirst
%tokentype { Token }
%error { happyError }
%token go { TokGo }
%%
Both :: { (Int, String) }
Both : go { (firstOrDefault [10, 20] 0, firstOrDefault [] "none") }
{
data Token = TokGo

firstOrDefault :: [a] -> a -> a
firstOrDefault (x : _) _        = x
firstOrDefault []      fallback = fallback

sample :: (Int, String)
sample = parseFirst [TokGo]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
