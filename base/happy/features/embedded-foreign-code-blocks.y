{
module FastAddParser where
}
%name parseAdd
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ } '+' { TokPlus }
%%
Sum :: { Int }
Sum : int '+' int { addFast $1 $3 }
{
data Token = TokInt Int | TokPlus

-- Embedded verbatim Haskell block bound to grammar semantic values.
addFast :: Int -> Int -> Int
addFast a b = a + b

happyError :: [Token] -> a
happyError _ = error "parse error"
}
