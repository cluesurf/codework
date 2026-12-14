%macro GREET 1-2 "!"
    db "Hello, ", %1, %2, 0
%endmacro

section .rodata
greet_default:  GREET "Ada"
greet_question: GREET "Ada", "?"
