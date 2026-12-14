Literate Liquid Haskell Greeting

In Bird-track literate Haskell, every executable line begins with a '>' marker
and is separated from surrounding prose paragraphs by blank lines. Liquid Haskell
checks refinement annotations inside the executable blocks directly.

> module LiterateSource (greet, example) where
>
> {-@ greet :: String -> { s:String | len s >= 8 } @-}
> greet :: String -> String
> greet name = "Hello, " ++ name ++ "!"
>
> example :: String
> example = greet "Ada"

Evaluating example produces "Hello, Ada!".
