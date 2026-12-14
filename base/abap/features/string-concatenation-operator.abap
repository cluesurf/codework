CLASS zcl_string_concat DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS full_name
      IMPORTING iv_first         TYPE string
                iv_last          TYPE string
      RETURNING VALUE(rv_full)   TYPE string.
ENDCLASS.

CLASS zcl_string_concat IMPLEMENTATION.
  METHOD full_name.
    rv_full = iv_first && ` ` && iv_last.
  ENDMETHOD.
ENDCLASS.
