# Quoted string literals interpret escape sequences such as \" and \n.
Greeting ← "Hello, \"world\"\n"

CharCount ← ⧻ Greeting
EndsWithLf ← =@\n ⊣ Greeting
⍤ "expected 15 characters" =15 CharCount
⍤ "expected trailing newline" EndsWithLf
&p [CharCount EndsWithLf]
