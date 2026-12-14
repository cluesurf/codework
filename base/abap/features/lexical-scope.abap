CLASS zcl_lexical_scope DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS add_base
      IMPORTING iv_x             TYPE i
      RETURNING VALUE(rv_result) TYPE i.

    CLASS-METHODS caller
      RETURNING VALUE(rv_result) TYPE i.
  PRIVATE SECTION.
    CONSTANTS gc_base TYPE i VALUE 10.
ENDCLASS.

CLASS zcl_lexical_scope IMPLEMENTATION.
  METHOD add_base.
    " Resolves gc_base from the defining class scope (10), never caller locals.
    rv_result = iv_x + gc_base.
  ENDMETHOD.

  METHOD caller.
    DATA(lv_base) = 100.
    ASSERT lv_base = 100.
    rv_result = add_base( 5 ).
  ENDMETHOD.
ENDCLASS.
