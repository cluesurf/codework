CLASS zcx_transient_fetch DEFINITION PUBLIC INHERITING FROM cx_static_check FINAL CREATE PUBLIC.
ENDCLASS.

CLASS zcl_retry_demo DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS fetch_with_retry
      IMPORTING iv_fail_once       TYPE abap_bool
      RETURNING VALUE(rv_attempts) TYPE i.
ENDCLASS.

CLASS zcl_retry_demo IMPLEMENTATION.
  METHOD fetch_with_retry.
    DATA lv_attempts TYPE i VALUE 0.
    TRY.
        IF iv_fail_once = abap_true AND lv_attempts = 0.
          RAISE EXCEPTION NEW zcx_transient_fetch( ).
        ENDIF.
        rv_attempts = lv_attempts.
      CATCH zcx_transient_fetch.
        lv_attempts += 1.
        RETRY.
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
