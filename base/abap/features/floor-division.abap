CLASS zcl_floor_division DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS verify_div
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_floor_division IMPLEMENTATION.
  METHOD verify_div.
    DATA(lv_pos) = 7 DIV 2.
    DATA(lv_neg) = -7 DIV 2.
    DATA(lv_both_neg) = -7 DIV -2.
    DATA(lv_trunc) = trunc( CONV decfloat34( -7 ) / 2 ).

    rv_ok = xsdbool( lv_pos = 3 AND lv_neg = -4 AND lv_both_neg = 3 AND lv_trunc = -3 ).
  ENDMETHOD.
ENDCLASS.
