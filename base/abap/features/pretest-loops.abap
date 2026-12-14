CLASS zcl_pretest_loops DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS halvings
      IMPORTING iv_n             TYPE i
      RETURNING VALUE(rv_steps)  TYPE i.
ENDCLASS.

CLASS zcl_pretest_loops IMPLEMENTATION.
  METHOD halvings.
    DATA(lv_cur) = iv_n.
    WHILE lv_cur > 1.
      lv_cur = lv_cur DIV 2.
      rv_steps += 1.
    ENDWHILE.
  ENDMETHOD.
ENDCLASS.
