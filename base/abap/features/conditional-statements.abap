CLASS zcl_cond_stmt DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS record_sign
      IMPORTING iv_n   TYPE i
      CHANGING  ct_log TYPE string_table.
ENDCLASS.

CLASS zcl_cond_stmt IMPLEMENTATION.
  METHOD record_sign.
    IF iv_n > 0.
      APPEND `pos` TO ct_log.
    ELSEIF iv_n = 0.
      APPEND `zero` TO ct_log.
    ELSE.
      APPEND `neg` TO ct_log.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
