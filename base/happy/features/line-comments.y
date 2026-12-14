{
module DoubleParser where
}
%name parseDouble
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ }
%%
Expr :: { Int }
Expr : int { doubleValue $1 }
{
data Token = TokInt Int

-- Computes twice the supplied integer argument.
doubleValue :: Int -> Int
doubleValue n =
  2 * n -- multiply input by two

happyError :: [Token] -> a
happyError _ = error "parse error"
}
