" Formatted canonically with SAP ABAP Pretty Printer / abap-cleaner (uppercase keywords, 2-space indent).
CLASS zcl_formatter_demo DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS greet
      IMPORTING iv_name        TYPE string
      RETURNING VALUE(rv_text) TYPE string.
ENDCLASS.

CLASS zcl_formatter_demo IMPLEMENTATION.
  METHOD greet.
    rv_text = |Hello, { iv_name }!|.
  ENDMETHOD.
ENDCLASS.
