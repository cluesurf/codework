# Run interactively via `uiua repl`; bindings persist across prompts in the live session.
X ← 21
Doubled ← × 2 X

⍤ "X * 2 should evaluate to 42" =42 Doubled
&p Doubled
