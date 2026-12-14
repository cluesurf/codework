CLASS zcl_default_arguments DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS greet
      IMPORTING iv_name          TYPE string
                iv_punctuation   TYPE string DEFAULT `!`
      RETURNING VALUE(rv_text)   TYPE string.

    CLASS-METHODS run_demo
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_default_arguments IMPLEMENTATION.
  METHOD greet.
    rv_text = |Hello, { iv_name }{ iv_punctuation }|.
  ENDMETHOD.

  METHOD run_demo.
    DATA(lv_default) = greet( `Ada` ).
    DATA(lv_custom) = greet( iv_name = `Ada` iv_punctuation = `?` ).
    rv_ok = xsdbool( lv_default = `Hello, Ada!` AND lv_custom = `Hello, Ada?` ).
  ENDMETHOD.
ENDCLASS.
