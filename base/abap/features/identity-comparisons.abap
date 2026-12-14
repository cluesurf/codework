CLASS lcl_node DEFINITION FINAL.
  PUBLIC SECTION.
    DATA mv_value TYPE i READ-ONLY.
    METHODS constructor IMPORTING iv_value TYPE i.
ENDCLASS.

CLASS lcl_node IMPLEMENTATION.
  METHOD constructor.
    mv_value = iv_value.
  ENDMETHOD.
ENDCLASS.

CLASS zcl_identity_demo DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS verify_identity
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_identity_demo IMPLEMENTATION.
  METHOD verify_identity.
    DATA(lo_first) = NEW lcl_node( 1 ).
    DATA(lo_second) = NEW lcl_node( 1 ).
    DATA(lo_same) = lo_first.

    DATA(lv_same_ref) = xsdbool( lo_first = lo_same ).
    DATA(lv_diff_ref) = xsdbool( lo_first = lo_second ).
    DATA(lv_same_val) = xsdbool( lo_first->mv_value = lo_second->mv_value ).
    rv_ok = xsdbool( lv_same_ref = abap_true AND lv_diff_ref = abap_false AND lv_same_val = abap_true ).
  ENDMETHOD.
ENDCLASS.
