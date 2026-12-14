{
module ClampParser where
}
%name parseClamp
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ }
%%
Clamp :: { Int }
Clamp : int int int { clamp $1 $2 $3 }
{
data Token = TokInt Int

clamp :: Int -> Int -> Int -> Int
clamp value low high = case value < low of {
  True  -> low;
  False -> case value > high of { True -> high; False -> value }
}

happyError :: [Token] -> a
happyError _ = error "parse error"
}
