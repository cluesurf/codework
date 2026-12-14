{
module ActiveParser where
}
%name parseActive
%tokentype { Token }
%error { happyError }
%token go { TokGo }
%%
Start :: { Int }
Start : go { activeValue }
{
data Token = TokGo

activeValue :: Int
activeValue =
  {- outer disabled block
     {- inner disabled expression: 10 + 20 -}
     still commented out: 99
  -}
  42

happyError :: [Token] -> a
happyError _ = error "parse error"
}
