\ Forth's outer interpreter (QUIT) persists definitions across REPL prompts
\ Input 1: bind x = 21 in the live dictionary
21 value x

\ Input 2: evaluate x * 2 immediately in the same session
x 2 * . cr \ 42
