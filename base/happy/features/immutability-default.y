{
module ImmutableDefaultParser where
import Data.IORef (newIORef, modifyIORef', readIORef)
}
%name parseStep
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ }
%%
Step :: { IO (Int, Int) }
Step : int { runDemo $1 }
{
data Token = TokInt Int

runDemo :: Int -> IO (Int, Int)
runDemo base = do
  let next = base + 5
  counter <- newIORef (0 :: Int)
  modifyIORef' counter (+ 1)
  modifyIORef' counter (+ 1)
  finalCount <- readIORef counter
  pure (next, finalCount)

happyError :: [Token] -> a
happyError _ = error "parse error"
}
