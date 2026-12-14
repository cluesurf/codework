CLASS zcx_task_failed DEFINITION PUBLIC INHERITING FROM cx_static_check FINAL CREATE PUBLIC.
ENDCLASS.

CLASS zcl_cleanup_demo DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS run_with_cleanup
      IMPORTING iv_should_fail TYPE abap_bool
      CHANGING  ct_log         TYPE string_table
      RAISING   zcx_task_failed.
ENDCLASS.

CLASS zcl_cleanup_demo IMPLEMENTATION.
  METHOD run_with_cleanup.
    APPEND `open` TO ct_log.
    TRY.
        IF iv_should_fail = abap_true.
          RAISE EXCEPTION NEW zcx_task_failed( ).
        ENDIF.
        APPEND `closed` TO ct_log.
      CLEANUP.
        APPEND `closed` TO ct_log.
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
