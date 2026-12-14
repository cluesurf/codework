CLASS zcl_floating_point DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS circle_area
      IMPORTING iv_radius      TYPE f
      RETURNING VALUE(rv_area) TYPE f.

    CLASS-METHODS check_zero_division
      RETURNING VALUE(rv_caught) TYPE abap_bool.
ENDCLASS.

CLASS zcl_floating_point IMPLEMENTATION.
  METHOD circle_area.
    CONSTANTS lc_pi TYPE f VALUE '3.141592653589793'.
    rv_area = lc_pi * iv_radius * iv_radius.
  ENDMETHOD.

  METHOD check_zero_division.
    DATA(lv_zero) = CONV f( 0 ).
    TRY.
        DATA(lv_inf) = CONV f( 1 ) / lv_zero.
        DATA(lv_nan) = lv_zero / lv_zero.
        ASSERT lv_inf <> lv_nan.
      CATCH cx_sy_zerodivide.
        rv_caught = abap_true.
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
