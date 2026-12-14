CLASS zcl_line_comments DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS double_value
      IMPORTING iv_n             TYPE i
      RETURNING VALUE(rv_result) TYPE i.
ENDCLASS.

CLASS zcl_line_comments IMPLEMENTATION.
* Full-line comments begin with an asterisk in column 1.
  METHOD double_value.
    rv_result = iv_n * 2. " Multiply the input by 2
  ENDMETHOD.
ENDCLASS.
