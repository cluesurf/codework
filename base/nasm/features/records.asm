struc Book
    .title: resq 1
    .pages: resq 1
endstruc

section .rodata
book_title: db "SICP", 0
sicp_book: istruc Book
    at Book.title, dq book_title
    at Book.pages, dq 657
iend

section .text
global read_book
read_book:
    mov rax, [rel sicp_book + Book.title]
    mov rdx, [rel sicp_book + Book.pages]
    ret
