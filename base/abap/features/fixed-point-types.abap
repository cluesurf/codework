CLASS zcl_fixed_point DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES ty_money TYPE p LENGTH 6 DECIMALS 2.

    CLASS-METHODS verify_money
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_fixed_point IMPLEMENTATION.
  METHOD verify_money.
    DATA(lv_sum) = CONV ty_money( '12.50' ) + CONV ty_money( '3.75' ).
    DATA(lv_doubled) = CONV ty_money( '10.00' ) * 2.

    rv_ok = xsdbool( lv_sum = CONV ty_money( '16.25' )
                 AND lv_doubled = CONV ty_money( '20.00' ) ).
  ENDMETHOD.
ENDCLASS.
