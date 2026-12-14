{
module LetPolyParser where
}
%name parsePoly
%tokentype { Token }
%error { happyError }
%token go { TokGo }
%%
Pair :: { (Int, String) }
Pair : go {
  let identity x = x
  in (identity 42, identity "ok")
}
{
data Token = TokGo

sample :: (Int, String)
sample = parsePoly [TokGo]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
