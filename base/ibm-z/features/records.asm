.struct 0
Book_title: .skip 8
Book_pages: .skip 8
.section .rodata
title_str: .asciz "SICP"
fmt_str:   .asciz "%s (%ld pages)"
book_rec:
    .quad title_str
    .quad 657
.extern snprintf
.section .text
.globl formatBook
formatBook:
    # %r2 = output buffer, %r3 = buffer size
    larl %r1, book_rec
    larl %r4, fmt_str
    lg %r5, Book_title(%r1)
    lg %r6, Book_pages(%r1)
    jg snprintf@PLT      # Produces "SICP (657 pages)"
