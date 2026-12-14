CLASS lcl_node DEFINITION FINAL.
  PUBLIC SECTION.
    DATA mv_value TYPE string.
    DATA mo_next  TYPE REF TO lcl_node.
    METHODS constructor IMPORTING iv_value TYPE string.
ENDCLASS.

CLASS lcl_node IMPLEMENTATION.
  METHOD constructor.
    mv_value = iv_value.
  ENDMETHOD.
ENDCLASS.

CLASS zcl_tracing_gc DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS run_gc_demo
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_tracing_gc IMPLEMENTATION.
  METHOD run_gc_demo.
    DATA(lo_head) = NEW lcl_node( `head` ).
    lo_head->mo_next = NEW lcl_node( `middle` ).
    lo_head->mo_next->mo_next = NEW lcl_node( `tail` ).

    DATA(lo_orphan_a) = NEW lcl_node( `a` ).
    DATA(lo_orphan_b) = NEW lcl_node( `b` ).
    lo_orphan_a->mo_next = lo_orphan_b.
    lo_orphan_b->mo_next = lo_orphan_a.
    DATA(lo_weak_a) = NEW cl_abap_weak_reference( lo_orphan_a ).
    CLEAR: lo_orphan_a, lo_orphan_b.

    cl_abap_memory_utilities=>do_garbage_collection( ).
    rv_ok = xsdbool( lo_head->mo_next->mo_next->mv_value = `tail`
                 AND lo_weak_a->get( ) IS NOT BOUND ).
  ENDMETHOD.
ENDCLASS.
