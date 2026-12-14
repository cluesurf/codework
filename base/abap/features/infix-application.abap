CLASS zcl_infix_application DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    " ABAP supports keyword infix operators such as MOD, DIV, AND, OR, and IN.
    CLASS-METHODS divides
      IMPORTING iv_divisor       TYPE i
                iv_dividend      TYPE i
      RETURNING VALUE(rv_result) TYPE abap_bool.
ENDCLASS.

CLASS zcl_infix_application IMPLEMENTATION.
  METHOD divides.
    rv_result = xsdbool( iv_divisor <> 0 AND iv_dividend MOD iv_divisor = 0 ).
  ENDMETHOD.
ENDCLASS.
