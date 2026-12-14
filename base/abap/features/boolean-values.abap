CLASS zcl_boolean_values DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS verify_booleans
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_boolean_values IMPLEMENTATION.
  METHOD verify_booleans.
    DATA(lv_is_ready) = abap_true.
    DATA(lv_has_error) = abap_false.

    DATA(lv_and_not) = xsdbool( lv_is_ready = abap_true AND NOT ( lv_has_error = abap_true ) ).
    DATA(lv_or_cmp) = xsdbool( lv_has_error = abap_true OR 3 > 5 ).
    rv_ok = xsdbool( lv_and_not = abap_true AND lv_or_cmp = abap_false ).
  ENDMETHOD.
ENDCLASS.
