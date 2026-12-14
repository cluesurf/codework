{
module ScopeParser where
}
%name parseScope
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ }
%%
Scoped :: { Int }
Scoped : int { caller $1 }
{
data Token = TokInt Int

base :: Int
base = 10

addBase :: Int -> Int
addBase x = x + base

caller :: Int -> Int
caller x = let base = 100 in seq base (addBase x)

sample :: Int
sample = parseScope [TokInt 5]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
