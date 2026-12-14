CLASS zcx_non_positive DEFINITION PUBLIC INHERITING FROM cx_static_check FINAL CREATE PUBLIC.
ENDCLASS.

CLASS zcl_exceptions DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS parse_positive
      IMPORTING iv_text         TYPE string
      RETURNING VALUE(rv_value) TYPE i
      RAISING   zcx_non_positive.

    CLASS-METHODS safe_positive
      IMPORTING iv_text         TYPE string
      RETURNING VALUE(rv_value) TYPE i.
ENDCLASS.

CLASS zcl_exceptions IMPLEMENTATION.
  METHOD parse_positive.
    DATA(lv_num) = CONV i( iv_text ).
    IF lv_num <= 0.
      RAISE EXCEPTION NEW zcx_non_positive( ).
    ENDIF.
    rv_value = lv_num.
  ENDMETHOD.

  METHOD safe_positive.
    TRY.
        rv_value = parse_positive( iv_text ).
      CATCH zcx_non_positive cx_sy_conversion_no_number.
        rv_value = 0.
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
