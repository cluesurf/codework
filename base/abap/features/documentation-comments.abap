CLASS zcl_documentation DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    "! <p class="shorttext synchronized">Doubles an integer value.</p>
    "! @parameter iv_n | Input integer to multiply by 2
    "! @parameter rv_result | Twice the supplied integer
    CLASS-METHODS double
      IMPORTING iv_n             TYPE i
      RETURNING VALUE(rv_result) TYPE i.
ENDCLASS.

CLASS zcl_documentation IMPLEMENTATION.
  METHOD double.
    rv_result = iv_n * 2.
  ENDMETHOD.
ENDCLASS.
