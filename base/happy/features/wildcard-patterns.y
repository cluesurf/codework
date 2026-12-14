{
module WildcardParser where
}
%name parseMiddle
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ }
%%
Mid :: { Int }
Mid : int int int { middle ($1, $2, $3) }
{
data Token = TokInt Int

middle :: (a, b, c) -> b
middle (_, y, _) = y

sample :: Int
sample = parseMiddle [TokInt 10, TokInt 20, TokInt 30]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
