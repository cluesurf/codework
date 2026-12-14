CLASS zcl_format_specifiers DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS format_row
      IMPORTING iv_label         TYPE string
                iv_value         TYPE decfloat34
      RETURNING VALUE(rv_row)    TYPE string.
ENDCLASS.

CLASS zcl_format_specifiers IMPLEMENTATION.
  METHOD format_row.
    rv_row = |{ iv_label WIDTH = 6 ALIGN = LEFT }={ iv_value DECIMALS = 2 }|.
  ENDMETHOD.
ENDCLASS.
