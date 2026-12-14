CLASS zcl_compound_assignment DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    DATA mv_call_counter TYPE i READ-ONLY.

    METHODS get_index
      RETURNING VALUE(rv_index) TYPE i.

    METHODS bump_slot
      CHANGING ct_counts TYPE int4_table.
ENDCLASS.

CLASS zcl_compound_assignment IMPLEMENTATION.
  METHOD get_index.
    mv_call_counter += 1.
    rv_index = 2.
  ENDMETHOD.

  METHOD bump_slot.
    ct_counts[ get_index( ) ] += 5.
  ENDMETHOD.
ENDCLASS.
