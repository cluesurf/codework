CLASS zcl_radix_literals DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS parse_base
      IMPORTING iv_digits        TYPE string
                iv_base          TYPE i
      RETURNING VALUE(rv_value)  TYPE i.

    CLASS-METHODS verify_forty_two
      RETURNING VALUE(rv_equal)  TYPE abap_bool.
ENDCLASS.

CLASS zcl_radix_literals IMPLEMENTATION.
  METHOD parse_base.
    DATA(lv_len) = strlen( iv_digits ).
    DATA(lv_pos) = 0.
    WHILE lv_pos < lv_len.
      DATA(lv_ch) = iv_digits+lv_pos(1).
      rv_value = rv_value * iv_base + CONV i( lv_ch ).
      lv_pos += 1.
    ENDWHILE.
  ENDMETHOD.

  METHOD verify_forty_two.
    CONSTANTS lc_hex TYPE x LENGTH 1 VALUE '2A'.
    DATA(lv_from_bin) = parse_base( iv_digits = `101010` iv_base = 2 ).
    DATA(lv_from_oct) = parse_base( iv_digits = `52` iv_base = 8 ).
    DATA(lv_from_hex) = CONV i( lc_hex ).
    rv_equal = xsdbool( lv_from_bin = 42 AND lv_from_oct = 42 AND lv_from_hex = 42 ).
  ENDMETHOD.
ENDCLASS.
