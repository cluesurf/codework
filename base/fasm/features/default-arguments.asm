format ELF64
public greeting_default
public greeting_question

macro greet sym, name, punctuation:'!' {
    sym db 'Hello, ', name, punctuation, 0
}

section '.rodata'
greet msg_default,  'Ada'           ; "Hello, Ada!"
greet msg_question, 'Ada', '?'      ; "Hello, Ada?"

section '.text' executable
greeting_default:
    lea rax, [msg_default]
    ret

greeting_question:
    lea rax, [msg_question]
    ret
