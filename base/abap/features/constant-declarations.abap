CLASS zcl_constants DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CONSTANTS gc_max_retries TYPE i VALUE 3.

    CLASS-METHODS total_attempts
      IMPORTING iv_extra         TYPE i
      RETURNING VALUE(rv_total)  TYPE i.
ENDCLASS.

CLASS zcl_constants IMPLEMENTATION.
  METHOD total_attempts.
    rv_total = gc_max_retries + iv_extra.
  ENDMETHOD.
ENDCLASS.
