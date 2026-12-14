CLASS zcl_null_literal DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS display_name
      IMPORTING ir_nickname      TYPE REF TO string
      RETURNING VALUE(rv_name)   TYPE string.

    CLASS-METHODS check_default
      RETURNING VALUE(rv_name)   TYPE string.
ENDCLASS.

CLASS zcl_null_literal IMPLEMENTATION.
  METHOD display_name.
    IF ir_nickname IS NOT BOUND.
      rv_name = `guest`.
    ELSE.
      rv_name = ir_nickname->*.
    ENDIF.
  ENDMETHOD.

  METHOD check_default.
    DATA lr_nickname TYPE REF TO string VALUE IS INITIAL.
    rv_name = display_name( lr_nickname ).
  ENDMETHOD.
ENDCLASS.
