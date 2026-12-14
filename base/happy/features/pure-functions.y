{
module PureParser where
}
%name parseSquareSum
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ }
%%
Squares :: { Int }
Squares : int int { squareSum $1 $2 }
{
data Token = TokInt Int

-- Pure signature statically forbids IO and global mutable state.
squareSum :: Int -> Int -> Int
squareSum a b = a * a + b * b

sample :: Int
sample = parseSquareSum [TokInt 3, TokInt 4]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
