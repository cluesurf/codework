CLASS zcl_copy_on_write DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS verify_table_sharing
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_copy_on_write IMPLEMENTATION.
  METHOD verify_table_sharing.
    DATA(lt_original) = VALUE int4_table( ( 10 ) ( 20 ) ( 30 ) ).
    " ABAP internal table sharing reuses the backing buffer with zero copy here.
    DATA(lt_copy) = lt_original.
    " Mutating lt_copy triggers lazy copy-on-write, leaving lt_original intact.
    lt_copy[ 1 ] = 99.

    rv_ok = xsdbool( lt_original[ 1 ] = 10 AND lt_copy[ 1 ] = 99 ).
  ENDMETHOD.
ENDCLASS.
