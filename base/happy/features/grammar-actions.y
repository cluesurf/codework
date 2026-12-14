{
module SumGrammar where
}
%name parseSum
%tokentype { Token }
%error { happyError }
%token
  int { TokInt $$ }
  '+' { TokPlus }
%%
Top :: { Int }
Top : int '+' int { $1 + $3 }
{
data Token = TokInt Int | TokPlus

sample :: Int
sample = parseSum [TokInt 19, TokPlus, TokInt 23]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
