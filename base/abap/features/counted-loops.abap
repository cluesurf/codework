CLASS zcl_counted_loops DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS sum_squares
      IMPORTING iv_start         TYPE i
                iv_end           TYPE i
      RETURNING VALUE(rv_total)  TYPE i.
ENDCLASS.

CLASS zcl_counted_loops IMPLEMENTATION.
  METHOD sum_squares.
    DATA(lv_steps) = iv_end - iv_start + 1.
    DO lv_steps TIMES.
      DATA(lv_i) = iv_start + sy-index - 1.
      rv_total += lv_i * lv_i.
    ENDDO.
  ENDMETHOD.
ENDCLASS.
