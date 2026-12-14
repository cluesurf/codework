{
module LineTotalParser where
}
%name parseLineTotal
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ }
%%
Total :: { Int }
Total : int int { lineTotal $1 $2 }
{
data Token = TokInt Int

lineTotal :: Int -> Int -> Int
lineTotal unitPrice quantity = unitPrice * quantity

sample :: Int
sample = parseLineTotal [TokInt 15, TokInt 3]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
