CLASS zcl_structural_eq DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_node,
             label  TYPE string,
             values TYPE int4_table,
           END OF ty_node.

    CLASS-METHODS compare_nodes
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_structural_eq IMPLEMENTATION.
  METHOD compare_nodes.
    DATA(ls_a) = VALUE ty_node( label = `a` values = VALUE #( ( 1 ) ( 2 ) ) ).
    DATA(ls_b) = VALUE ty_node( label = `a` values = VALUE #( ( 1 ) ( 2 ) ) ).
    DATA(ls_c) = VALUE ty_node( label = `a` values = VALUE #( ( 1 ) ( 3 ) ) ).
    rv_ok = xsdbool( ls_a = ls_b AND ls_a <> ls_c ).
  ENDMETHOD.
ENDCLASS.
