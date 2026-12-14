BITS 64
struc Book
    .title: resq 1
    .pages: resq 1
endstruc

section .rodata
sicp_title: db "SICP", 0
book_record:
    istruc Book
        at Book.title, dq sicp_title
        at Book.pages, dq 657
    iend

section .text
global get_book_pages
get_book_pages:
    mov rax, [rel book_record + Book.pages]
    ret
