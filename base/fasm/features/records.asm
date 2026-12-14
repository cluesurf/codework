format ELF64
public get_book_fields

struc Book title_ptr, page_count {
    .title dq title_ptr
    .pages dd page_count
}

section '.rodata'
sicp_title db 'SICP', 0
sicp_book  Book sicp_title, 657

section '.text' executable
get_book_fields:
    mov rax, qword [sicp_book.title] ; "SICP"
    mov edx, dword [sicp_book.pages] ; 657
    ret
