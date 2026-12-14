CLASS zcl_type_aliases DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_float_pair,
             x TYPE f,
             y TYPE f,
           END OF ty_float_pair,
           ty_point_2d TYPE ty_float_pair.

    CLASS-METHODS manhattan
      IMPORTING is_point         TYPE ty_point_2d
      RETURNING VALUE(rv_dist)   TYPE f.

    CLASS-METHODS run_demo
      RETURNING VALUE(rv_dist)   TYPE f.
ENDCLASS.

CLASS zcl_type_aliases IMPLEMENTATION.
  METHOD manhattan.
    rv_dist = abs( is_point-x ) + abs( is_point-y ).
  ENDMETHOD.

  METHOD run_demo.
    DATA(ls_pair) = VALUE ty_float_pair( x = '3.0' y = '4.0' ).
    rv_dist = manhattan( ls_pair ).
  ENDMETHOD.
ENDCLASS.
