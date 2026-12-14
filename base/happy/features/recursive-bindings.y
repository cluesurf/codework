{
module FactParser where
}
%name parseFact
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ }
%%
Fact :: { Int }
Fact : int {
  let factorial n = if n <= 1 then 1 else n * factorial (n - 1)
  in factorial $1
}
{
data Token = TokInt Int

sample :: Int
sample = parseFact [TokInt 5]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
