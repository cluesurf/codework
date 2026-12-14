CLASS zcl_call_by_reference DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS swap_values
      CHANGING cv_left  TYPE i
               cv_right TYPE i.

    CLASS-METHODS run_demo
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_call_by_reference IMPLEMENTATION.
  METHOD swap_values.
    DATA(lv_saved) = cv_left.
    cv_left = cv_right.
    cv_right = lv_saved.
  ENDMETHOD.

  METHOD run_demo.
    DATA(lv_alpha) = 10.
    DATA(lv_beta) = 25.
    swap_values( CHANGING cv_left = lv_alpha cv_right = lv_beta ).
    rv_ok = xsdbool( lv_alpha = 25 AND lv_beta = 10 ).
  ENDMETHOD.
ENDCLASS.
