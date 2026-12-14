{
module LazyParser where
}
%name parseLazy
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ }
%%
LazyPair :: { (Int, Int) }
LazyPair : int {
  let score = computeScore $1
  in (ignoreFirst score 0, addSelf score)
}
{
data Token = TokInt Int

computeScore :: Int -> Int
computeScore n = n

ignoreFirst :: Int -> Int -> Int
ignoreFirst _ fallback = fallback

addSelf :: Int -> Int
addSelf lazyValue = lazyValue + lazyValue

sample :: (Int, Int)
sample = parseLazy [TokInt 21]

happyError :: [Token] -> a
happyError _ = error "parse error"
}
