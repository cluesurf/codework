CLASS zcx_port_format DEFINITION PUBLIC INHERITING FROM cx_static_check FINAL CREATE PUBLIC.
ENDCLASS.

CLASS zcl_checked_exceptions DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS read_port
      IMPORTING iv_text        TYPE string
      RETURNING VALUE(rv_port) TYPE i
      RAISING   zcx_port_format.

    CLASS-METHODS safe_read_port
      IMPORTING iv_text        TYPE string
      RETURNING VALUE(rv_port) TYPE i.
ENDCLASS.

CLASS zcl_checked_exceptions IMPLEMENTATION.
  METHOD read_port.
    TRY.
        rv_port = CONV i( iv_text ).
      CATCH cx_sy_conversion_no_number.
        RAISE EXCEPTION NEW zcx_port_format( ).
    ENDTRY.
  ENDMETHOD.

  METHOD safe_read_port.
    TRY.
        rv_port = read_port( iv_text ).
      CATCH zcx_port_format.
        rv_port = 0.
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
