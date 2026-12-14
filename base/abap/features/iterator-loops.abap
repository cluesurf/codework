CLASS zcl_iterator_loops DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS total_chars
      IMPORTING it_words         TYPE string_table
      RETURNING VALUE(rv_total)  TYPE i.
ENDCLASS.

CLASS zcl_iterator_loops IMPLEMENTATION.
  METHOD total_chars.
    LOOP AT it_words INTO DATA(lv_word).
      rv_total += strlen( lv_word ).
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
