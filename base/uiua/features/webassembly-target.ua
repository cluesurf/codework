# Uiua compiles and executes natively in WebAssembly (uiua-wasm / browser runtime),
# exposing Add with signature |2.1 so Add(20, 22) returns 42.
Add ← |2.1 +

Result ← Add 20 22
⍤ "expected 42" =42 Result
&p Result
