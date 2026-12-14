{
module InferParser where
}
%name parseSum
%tokentype { Token }
%error { happyError }
%token go { TokGo }
%%
Sum :: { Int }
Sum : go {
  let items   = [1, 2, 3]
      doubled = map (* 2) items
  in sum doubled
}
{
data Token = TokGo

sample :: Int
sample = parseSum [TokGo]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
