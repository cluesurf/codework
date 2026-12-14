\ Entry word compiled to native machine code by turnkey Forth compilers
: greet ( -- )
  ." Hello, Ada!" cr ;

\ Build a standalone native executable in VFX Forth or SwiftForth:
\   ' greet turnkey hello
\ Running ./hello executes native code and prints: Hello, Ada!
greet
