CLASS zcl_string_literals DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS greeting_length
      RETURNING VALUE(rv_length) TYPE i.
ENDCLASS.

CLASS zcl_string_literals IMPLEMENTATION.
  METHOD greeting_length.
    DATA(lv_greeting) = |Hello, "world"\n|.
    rv_length = strlen( lv_greeting ).
  ENDMETHOD.
ENDCLASS.
