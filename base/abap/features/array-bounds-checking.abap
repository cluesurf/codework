CLASS zcl_bounds_checking DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS read_at
      IMPORTING it_nums         TYPE int4_table
                iv_index        TYPE i
      RETURNING VALUE(rv_value) TYPE i
      RAISING   cx_sy_itab_line_not_found.

    CLASS-METHODS verify_bounds
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_bounds_checking IMPLEMENTATION.
  METHOD read_at.
    " ABAP internal tables use 1-based indexing and raise cx_sy_itab_line_not_found out of bounds.
    rv_value = it_nums[ iv_index + 1 ].
  ENDMETHOD.

  METHOD verify_bounds.
    DATA(lt_nums) = VALUE int4_table( ( 10 ) ( 20 ) ( 30 ) ).
    DATA(lv_valid) = read_at( it_nums = lt_nums iv_index = 2 ).
    DATA(lv_trapped) = abap_false.
    TRY.
        read_at( it_nums = lt_nums iv_index = 5 ).
      CATCH cx_sy_itab_line_not_found.
        lv_trapped = abap_true.
    ENDTRY.
    rv_ok = xsdbool( lv_valid = 30 AND lv_trapped = abap_true ).
  ENDMETHOD.
ENDCLASS.
