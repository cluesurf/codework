{
module DoNotationParser where
import Text.Read (readMaybe)
}
%name parseAddStrings
%tokentype { Token }
%monad { Maybe }
%error { happyError }
%token text { TokText $$ }
%%
Sum :: { Int }
Sum : text text {% do
  x <- readMaybe $1
  y <- readMaybe $2
  pure (x + y)
}
{
data Token = TokText String

sample :: Maybe Int
sample = parseAddStrings [TokText "12", TokText "30"]

happyError :: [Token] -> Maybe a
happyError _ = Nothing
}
