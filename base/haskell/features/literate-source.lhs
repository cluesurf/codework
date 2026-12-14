Literate Greeting

In Bird-track Literate Haskell, every executable line begins with a '>' marker
and must be separated from surrounding prose by blank lines.

> module LiterateSource (greet, example) where
>
> greet :: String -> String
> greet name = "Hello, " ++ name ++ "!"
>
> example :: String
> example = greet "Ada"

Evaluating example produces "Hello, Ada!".
