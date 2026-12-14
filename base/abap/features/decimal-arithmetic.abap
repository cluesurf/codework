CLASS zcl_decimal_arithmetic DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS verify_exact_decimal
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_decimal_arithmetic IMPLEMENTATION.
  METHOD verify_exact_decimal.
    DATA(lv_sum) = CONV decfloat34( '0.1' ) + CONV decfloat34( '0.2' ).
    DATA(lv_total) = CONV decfloat34( '19.99' ) * 3.

    rv_ok = xsdbool( lv_sum   = CONV decfloat34( '0.3' )
                 AND lv_total = CONV decfloat34( '59.97' ) ).
  ENDMETHOD.
ENDCLASS.
