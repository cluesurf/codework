{
module SigilParser where
}
%name parseSigils
%tokentype { Token }
%error { happyError }
%token
  scalar { TokScalar $$ }
  array  { TokArray $$ }
  table  { TokMap $$ }
%%
Total :: { Int }
Total : scalar array table { $1 + length $2 }
{
data Token = TokScalar Int | TokArray [Int] | TokMap [(String, Int)]

-- % directives, $$ token payload, and $1/$2/$3 positional sigils.
result :: Int
result = parseSigils [TokScalar 2, TokArray [10, 20], TokMap [("active", 1)]]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
