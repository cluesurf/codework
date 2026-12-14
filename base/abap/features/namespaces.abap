" ABAP isolates global repository objects with registered /namespace/ prefixes.
CLASS /csv/cl_formatter DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS format
      IMPORTING it_fields      TYPE string_table
      RETURNING VALUE(rv_line) TYPE string.
ENDCLASS.

CLASS /csv/cl_formatter IMPLEMENTATION.
  METHOD format.
    rv_line = concat_lines_of( table = it_fields sep = `,` ).
  ENDMETHOD.
ENDCLASS.

CLASS /tsv/cl_formatter DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS format
      IMPORTING it_fields      TYPE string_table
      RETURNING VALUE(rv_line) TYPE string.
ENDCLASS.

CLASS /tsv/cl_formatter IMPLEMENTATION.
  METHOD format.
    rv_line = concat_lines_of( table = it_fields sep = cl_abap_char_utilities=>horizontal_tab ).
  ENDMETHOD.
ENDCLASS.

CLASS zcl_namespace_caller DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS verify_formats
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_namespace_caller IMPLEMENTATION.
  METHOD verify_formats.
    DATA(lt_row) = VALUE string_table( ( `a` ) ( `b` ) ).
    DATA(lv_csv) = /csv/cl_formatter=>format( lt_row ).
    DATA(lv_tsv) = /tsv/cl_formatter=>format( lt_row ).
    rv_ok = xsdbool( lv_csv = `a,b`
                 AND lv_tsv = |a{ cl_abap_char_utilities=>horizontal_tab }b| ).
  ENDMETHOD.
ENDCLASS.
