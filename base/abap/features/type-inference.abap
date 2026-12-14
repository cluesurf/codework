CLASS zcl_type_inference DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS sum_doubled
      RETURNING VALUE(rv_sum) TYPE i.
ENDCLASS.

CLASS zcl_type_inference IMPLEMENTATION.
  METHOD sum_doubled.
    DATA(lt_nums) = VALUE int4_table( ( 1 ) ( 2 ) ( 3 ) ).
    DATA(lv_total) = REDUCE i( INIT s = 0
                               FOR n IN lt_nums
                               NEXT s += n * 2 ).
    rv_sum = lv_total.
  ENDMETHOD.
ENDCLASS.
