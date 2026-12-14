" Hover type info and go-to-definition served by abaplint-lsp or SAP ADT:
"   hover greet -> CLASS-METHODS greet IMPORTING iv_name TYPE string RETURNING VALUE(rv_text) TYPE string
CLASS zcl_lsp_demo DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS greet
      IMPORTING iv_name        TYPE string
      RETURNING VALUE(rv_text) TYPE string.
ENDCLASS.

CLASS zcl_lsp_demo IMPLEMENTATION.
  METHOD greet.
    rv_text = |Hello, { iv_name }!|.
  ENDMETHOD.
ENDCLASS.
