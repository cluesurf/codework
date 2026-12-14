# Literate Greeting

In Literate Agda Markdown, prose outside fenced `agda` blocks is ignored by the
type checker, while fenced code blocks are compiled as one module.

```agda
module LiterateSource where

open import Data.String using (String; _++_)

greet : String → String
greet name = "Hello, " ++ name ++ "!"

example : String
example = greet "Ada"
```

Evaluating `example` produces `"Hello, Ada!"`.
