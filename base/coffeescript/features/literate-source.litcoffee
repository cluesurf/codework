# Literate Greeting

In Literate CoffeeScript, prose is written in plain Markdown and indented
four-space blocks are compiled as executable source code.

    greet = (name) ->
      "Hello, #{name}!"

    example = greet "Ada"

Evaluating `example` produces `"Hello, Ada!"`.
