CLASS lcl_shape DEFINITION ABSTRACT.
  PUBLIC SECTION.
    METHODS area ABSTRACT
      RETURNING VALUE(rv_area) TYPE decfloat34.
    METHODS summary
      RETURNING VALUE(rv_text) TYPE string.
ENDCLASS.

CLASS lcl_shape IMPLEMENTATION.
  METHOD summary.
    rv_text = |area={ area( ) DECIMALS = 1 }|.
  ENDMETHOD.
ENDCLASS.

CLASS lcl_rectangle DEFINITION INHERITING FROM lcl_shape FINAL.
  PUBLIC SECTION.
    METHODS constructor
      IMPORTING iv_width  TYPE decfloat34
                iv_height TYPE decfloat34.
    METHODS area REDEFINITION.
  PRIVATE SECTION.
    DATA mv_width  TYPE decfloat34.
    DATA mv_height TYPE decfloat34.
ENDCLASS.

CLASS lcl_rectangle IMPLEMENTATION.
  METHOD constructor.
    super->constructor( ).
    mv_width = iv_width.
    mv_height = iv_height.
  ENDMETHOD.

  METHOD area.
    rv_area = mv_width * mv_height.
  ENDMETHOD.
ENDCLASS.

CLASS zcl_abstract_demo DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS run_demo
      RETURNING VALUE(rv_summary) TYPE string.
ENDCLASS.

CLASS zcl_abstract_demo IMPLEMENTATION.
  METHOD run_demo.
    " NEW lcl_shape( ) is a compile error because lcl_shape is ABSTRACT.
    DATA(lo_rect) = NEW lcl_rectangle( iv_width = '4.0' iv_height = '5.0' ).
    rv_summary = lo_rect->summary( ).
  ENDMETHOD.
ENDCLASS.
