Literate Greeting

In Bird-track Literate Idris 2, executable declarations are marked with a leading
'>' character while surrounding paragraphs serve as documentation.

> module LiterateSource
>
> public export
> greet : String -> String
> greet name = "Hello, " ++ name ++ "!"
>
> public export
> example : String
> example = greet "Ada"

Evaluating example produces "Hello, Ada!".
