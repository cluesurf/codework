CLASS zcl_early_return DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS first_even
      IMPORTING it_nums          TYPE int4_table
      RETURNING VALUE(rv_result) TYPE i.
ENDCLASS.

CLASS zcl_early_return IMPLEMENTATION.
  METHOD first_even.
    LOOP AT it_nums INTO DATA(lv_num).
      IF lv_num MOD 2 = 0.
        rv_result = lv_num.
        RETURN.
      ENDIF.
    ENDLOOP.
    rv_result = -1.
  ENDMETHOD.
ENDCLASS.
