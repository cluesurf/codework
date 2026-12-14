# `uiua run` compiles source into portable stack-VM bytecode and executes it on the Uiua VM.
Hello ← |1.1 $"Hello, _!"

Message ← Hello "Ada"
⍤ "expected Hello, Ada!" ≍ "Hello, Ada!" Message
&p Message
