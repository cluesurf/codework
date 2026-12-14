CLASS zcl_local_inference DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES ty_float_tab TYPE STANDARD TABLE OF f WITH EMPTY KEY.

    CLASS-METHODS summarize
      RETURNING VALUE(rv_total) TYPE i.
ENDCLASS.

CLASS zcl_local_inference IMPLEMENTATION.
  METHOD summarize.
    DATA(lv_count) = 42.
    DATA(lt_scores) = VALUE ty_float_tab( ( CONV f( '1.5' ) ) ( CONV f( '2.5' ) ) ).
    rv_total = lv_count + lines( lt_scores ).
  ENDMETHOD.
ENDCLASS.
