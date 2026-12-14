{
module PrecParser where
}
%name parseExpr
%tokentype { Token }
%error { happyError }
%token
  int   { TokInt $$ }
  '+'   { TokPlus }
  '+++' { TokTriPlus }
%left '+'
%left '+++'
%%
Expr :: { Int }
Expr : Expr '+' Expr   { $1 + $3 }
     | Expr '+++' Expr { $1 * $3 + 1 }
     | int             { $1 }
{
data Token = TokInt Int | TokPlus | TokTriPlus
sample :: Int
sample = parseExpr [TokInt 1, TokPlus, TokInt 2, TokTriPlus, TokInt 3]
happyError :: [Token] -> a
happyError _ = error "parse error"
}
