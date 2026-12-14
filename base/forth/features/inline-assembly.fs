\ ANS Forth CODE ... END-CODE embeds target assembly directly in a word
\ x86-64 postfix Forth assembler: rbx holds TOS, rbp holds data stack pointer
code add-asm ( a b -- sum )
  0 [rbp] rbx add, \ add second stack item a into TOS register b
  8 # rbp add,     \ pop consumed cell from the data stack
  next,            \ dispatch next threaded Forth word
end-code

19 23 add-asm . cr \ 42
