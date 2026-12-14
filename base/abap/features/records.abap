CLASS zcl_records DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_book,
             title TYPE string,
             pages TYPE i,
           END OF ty_book.

    CLASS-METHODS summarize_book
      RETURNING VALUE(rv_summary) TYPE string.
ENDCLASS.

CLASS zcl_records IMPLEMENTATION.
  METHOD summarize_book.
    FINAL(ls_book) = VALUE ty_book( title = `SICP` pages = 657 ).
    rv_summary = |{ ls_book-title } ({ ls_book-pages } pages)|.
  ENDMETHOD.
ENDCLASS.
