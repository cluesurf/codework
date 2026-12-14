CLASS zcl_fixed_width_ints DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS byte_sizes
      RETURNING VALUE(rv_summary) TYPE string.
ENDCLASS.

CLASS zcl_fixed_width_ints IMPLEMENTATION.
  METHOD byte_sizes.
    DATA lv_small   TYPE int1 VALUE 127.
    DATA lv_port    TYPE x LENGTH 2 VALUE 'FFFF'.
    DATA lv_counter TYPE int8 VALUE 1000000000000.

    DATA(lv_s1) = cl_abap_typedescr=>describe_by_data( lv_small )->length.
    DATA(lv_s2) = cl_abap_typedescr=>describe_by_data( lv_port )->length.
    DATA(lv_s8) = cl_abap_typedescr=>describe_by_data( lv_counter )->length.
    rv_summary = |{ lv_s1 },{ lv_s2 },{ lv_s8 }|.
  ENDMETHOD.
ENDCLASS.
