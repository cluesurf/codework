CLASS lcl_value DEFINITION.
ENDCLASS.

CLASS lcl_string_value DEFINITION INHERITING FROM lcl_value.
  PUBLIC SECTION.
    DATA mv_text TYPE string READ-ONLY.
    METHODS constructor IMPORTING iv_text TYPE string.
ENDCLASS.

CLASS lcl_string_value IMPLEMENTATION.
  METHOD constructor.
    super->constructor( ).
    mv_text = iv_text.
  ENDMETHOD.
ENDCLASS.

CLASS lcl_checked_downcasts DEFINITION FINAL.
  PUBLIC SECTION.
    CLASS-METHODS string_length_or_minus_one
      IMPORTING io_value         TYPE REF TO lcl_value
      RETURNING VALUE(rv_length) TYPE i.
ENDCLASS.

CLASS lcl_checked_downcasts IMPLEMENTATION.
  METHOD string_length_or_minus_one.
    TRY.
        DATA(lo_str) = CAST lcl_string_value( io_value ).
        rv_length = strlen( lo_str->mv_text ).
      CATCH cx_sy_move_cast_error.
        rv_length = -1.
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
