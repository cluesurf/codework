{
module HofParser where
}
%name parseTwice
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ }
%%
Twice :: { Int }
Twice : int { applyTwice (\x -> x + 3) $1 }
{
data Token = TokInt Int

applyTwice :: (Int -> Int) -> Int -> Int
applyTwice fn value = fn (fn value)

sample :: Int
sample = parseTwice [TokInt 4]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
