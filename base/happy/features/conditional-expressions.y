{
module TierParser where
}
%name parseTier
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ }
%%
Tier :: { String }
Tier : int {
  let tier = if $1 >= 30 then "hot" else if $1 >= 15 then "mild" else "cold"
  in tier
}
{
data Token = TokInt Int

sample :: String
sample = parseTier [TokInt 22]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
