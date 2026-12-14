{
module ClosureParser where
}
%name parseAdder
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ }
%%
Sum :: { Int }
Sum : int int { let addStep = makeAdder $1 in addStep $2 }
{
data Token = TokInt Int

makeAdder :: Int -> (Int -> Int)
makeAdder step = \x -> x + step

sample :: Int
sample = parseAdder [TokInt 5, TokInt 7]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
