{
module FirstClassParser where
}
%name parsePipe
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ }
%%
Pipe :: { Int }
Pipe : int { foldl (\acc fn -> fn acc) $1 [addOne, square] }
{
data Token = TokInt Int

addOne :: Int -> Int
addOne x = x + 1

square :: Int -> Int
square x = x * x

sample :: Int
sample = parsePipe [TokInt 3]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
