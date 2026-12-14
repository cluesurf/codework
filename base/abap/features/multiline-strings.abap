CLASS zcl_multiline_strings DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS line_count
      RETURNING VALUE(rv_count) TYPE i.
ENDCLASS.

CLASS zcl_multiline_strings IMPLEMENTATION.
  METHOD line_count.
    DATA(lv_address) =
      |Line 1| && cl_abap_char_utilities=>newline &&
      |Line 2|.

    SPLIT lv_address AT cl_abap_char_utilities=>newline INTO TABLE DATA(lt_lines).
    rv_count = lines( lt_lines ).
  ENDMETHOD.
ENDCLASS.
