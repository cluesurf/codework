CLASS zcl_ranges DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS sum_even_range
      IMPORTING iv_start         TYPE i
                iv_end           TYPE i
                iv_step          TYPE i
      RETURNING VALUE(rv_total)  TYPE i.
ENDCLASS.

CLASS zcl_ranges IMPLEMENTATION.
  METHOD sum_even_range.
    rv_total = REDUCE i(
      INIT lv_sum = 0
      FOR lv_n = iv_start THEN lv_n + iv_step UNTIL lv_n > iv_end
      NEXT lv_sum += lv_n ).
  ENDMETHOD.
ENDCLASS.
