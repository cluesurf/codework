CLASS zcl_implicit_conversions DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES ty_meters TYPE p LENGTH 8 DECIMALS 0.

    CLASS-METHODS walk_distance
      IMPORTING iv_distance      TYPE ty_meters
      RETURNING VALUE(rv_text)   TYPE string.

    CLASS-METHODS run_demo
      RETURNING VALUE(rv_text)   TYPE string.
ENDCLASS.

CLASS zcl_implicit_conversions IMPLEMENTATION.
  METHOD walk_distance.
    rv_text = |{ iv_distance }m|.
  ENDMETHOD.

  METHOD run_demo.
    " ABAP implicitly converts integer literal 5 into packed type ty_meters.
    rv_text = walk_distance( 5 ).
  ENDMETHOD.
ENDCLASS.
