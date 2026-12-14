CLASS lcx_invalid_dimensions DEFINITION INHERITING FROM cx_static_check FINAL.
ENDCLASS.

CLASS lcl_rectangle DEFINITION FINAL.
  PUBLIC SECTION.
    DATA mv_width  TYPE i READ-ONLY.
    DATA mv_height TYPE i READ-ONLY.
    DATA mv_area   TYPE i READ-ONLY.

    METHODS constructor
      IMPORTING iv_width  TYPE i
                iv_height TYPE i
      RAISING   lcx_invalid_dimensions.
ENDCLASS.

CLASS lcl_rectangle IMPLEMENTATION.
  METHOD constructor.
    IF iv_width <= 0 OR iv_height <= 0.
      RAISE EXCEPTION NEW lcx_invalid_dimensions( ).
    ENDIF.
    mv_width = iv_width.
    mv_height = iv_height.
    mv_area = iv_width * iv_height.
  ENDMETHOD.
ENDCLASS.

CLASS zcl_constructor_demo DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS verify_constructor
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_constructor_demo IMPLEMENTATION.
  METHOD verify_constructor.
    DATA(lo_valid) = NEW lcl_rectangle( iv_width = 3 iv_height = 6 ).
    DATA(lv_rejected) = abap_false.
    TRY.
        DATA(lo_bad) = NEW lcl_rectangle( iv_width = -1 iv_height = 4 ).
        ASSERT lo_bad IS BOUND.
      CATCH lcx_invalid_dimensions.
        lv_rejected = abap_true.
    ENDTRY.
    rv_ok = xsdbool( lo_valid->mv_area = 18 AND lv_rejected = abap_true ).
  ENDMETHOD.
ENDCLASS.
