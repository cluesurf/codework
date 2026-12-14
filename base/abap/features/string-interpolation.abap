CLASS zcl_string_interpolation DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS format_status
      IMPORTING iv_name          TYPE string
                iv_unread_count  TYPE i
      RETURNING VALUE(rv_text)   TYPE string.
ENDCLASS.

CLASS zcl_string_interpolation IMPLEMENTATION.
  METHOD format_status.
    rv_text = |Hello, { iv_name } ({ iv_unread_count } unread)|.
  ENDMETHOD.
ENDCLASS.
