CLASS zcl_static_typing DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS line_total
      IMPORTING iv_unit_price    TYPE i
                iv_quantity      TYPE i
      RETURNING VALUE(rv_total)  TYPE i.
ENDCLASS.

CLASS zcl_static_typing IMPLEMENTATION.
  METHOD line_total.
    rv_total = iv_unit_price * iv_quantity.
  ENDMETHOD.
ENDCLASS.
