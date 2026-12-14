CLASS zcl_continue_loop DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS sum_positive
      IMPORTING it_items         TYPE int4_table
      RETURNING VALUE(rv_total)  TYPE i.
ENDCLASS.

CLASS zcl_continue_loop IMPLEMENTATION.
  METHOD sum_positive.
    LOOP AT it_items INTO DATA(lv_item).
      IF lv_item < 0.
        CONTINUE.
      ENDIF.
      rv_total += lv_item.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
