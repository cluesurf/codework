CLASS zcl_assertions DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS positive_ratio
      IMPORTING iv_numerator     TYPE i
                iv_denominator   TYPE i
      RETURNING VALUE(rv_ratio)  TYPE i.
ENDCLASS.

CLASS zcl_assertions IMPLEMENTATION.
  METHOD positive_ratio.
    ASSERT iv_denominator > 0.
    rv_ratio = iv_numerator DIV iv_denominator.
  ENDMETHOD.
ENDCLASS.
