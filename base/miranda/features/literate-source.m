A Miranda literate script embeds executable code lines marked with '>'.
The compiler ignores surrounding prose paragraphs separated by blank lines.

> greet :: [char] -> [char]
> greet name = "Hello, " ++ name ++ "!"
>
> message :: [char]
> message = greet "Ada"

Evaluating message produces "Hello, Ada!".
