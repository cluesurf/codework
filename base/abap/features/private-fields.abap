CLASS lcl_secret_counter DEFINITION FINAL.
  PUBLIC SECTION.
    METHODS next
      RETURNING VALUE(rv_value) TYPE i.
  PRIVATE SECTION.
    DATA mv_count TYPE i VALUE 0.
ENDCLASS.

CLASS lcl_secret_counter IMPLEMENTATION.
  METHOD next.
    mv_count += 1.
    rv_value = mv_count.
  ENDMETHOD.
ENDCLASS.

CLASS zcl_private_demo DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS verify_counter
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_private_demo IMPLEMENTATION.
  METHOD verify_counter.
    DATA(lo_counter) = NEW lcl_secret_counter( ).
    " lo_counter->mv_count is rejected at compile time because mv_count is PRIVATE.
    DATA(lv_first) = lo_counter->next( ).
    DATA(lv_second) = lo_counter->next( ).
    rv_ok = xsdbool( lv_first = 1 AND lv_second = 2 ).
  ENDMETHOD.
ENDCLASS.
