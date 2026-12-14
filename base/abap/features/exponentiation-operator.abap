CLASS zcl_exponentiation DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS verify_powers
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_exponentiation IMPLEMENTATION.
  METHOD verify_powers.
    DATA(lv_chained) = 2 ** 3 ** 2.
    DATA(lv_three_fourth) = 3 ** 4.
    DATA(lv_negated) = - 2 ** 2.

    rv_ok = xsdbool( lv_chained = 512 AND lv_three_fourth = 81 AND lv_negated = -4 ).
  ENDMETHOD.
ENDCLASS.
