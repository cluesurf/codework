{
module PrintableParser where
}
%name parseRendered
%tokentype { Token }
%error { happyError }
%token int { TokInt $$ } flag { TokBool $$ }
%%
Rendered :: { String }
Rendered : int flag { formatPair $1 $2 }
{
data Token = TokInt Int | TokBool Bool

class Printable a where
  render :: a -> String

instance Printable Int where render = show
instance Printable Bool where render b = if b then "true" else "false"

formatPair :: (Printable a, Printable b) => a -> b -> String
formatPair a b = render a ++ ": " ++ render b

happyError :: [Token] -> a
happyError _ = error "parse error"
}
