CLASS zcl_list_comprehensions DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS even_squares
      RETURNING VALUE(rt_result) TYPE int4_table.
ENDCLASS.

CLASS zcl_list_comprehensions IMPLEMENTATION.
  METHOD even_squares.
    rt_result = VALUE int4_table(
      FOR lv_n = 1 THEN lv_n + 1 UNTIL lv_n > 10
      LINES OF COND int4_table(
        WHEN lv_n MOD 2 = 0 THEN VALUE #( ( lv_n * lv_n ) )
        ELSE VALUE #( ) ) ).
  ENDMETHOD.
ENDCLASS.
