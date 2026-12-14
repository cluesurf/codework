CLASS zcx_port_error DEFINITION PUBLIC INHERITING FROM cx_static_check FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    DATA mv_reason TYPE string READ-ONLY.
    METHODS constructor IMPORTING iv_reason TYPE string.
ENDCLASS.

CLASS zcx_port_error IMPLEMENTATION.
  METHOD constructor.
    super->constructor( ).
    mv_reason = iv_reason.
  ENDMETHOD.
ENDCLASS.

CLASS zcl_port_opener DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS parse_port
      IMPORTING iv_raw         TYPE string
      RETURNING VALUE(rv_port) TYPE i
      RAISING   zcx_port_error.

    CLASS-METHODS check_privileged
      IMPORTING iv_port        TYPE i
      RETURNING VALUE(rv_port) TYPE i
      RAISING   zcx_port_error.

    CLASS-METHODS open_port
      IMPORTING iv_raw         TYPE string
      RETURNING VALUE(rv_port) TYPE i
      RAISING   zcx_port_error.
ENDCLASS.

CLASS zcl_port_opener IMPLEMENTATION.
  METHOD parse_port.
    TRY.
        rv_port = CONV i( iv_raw ).
      CATCH cx_sy_conversion_no_number.
        RAISE EXCEPTION NEW zcx_port_error( `invalid port` ).
    ENDTRY.
  ENDMETHOD.

  METHOD check_privileged.
    IF iv_port < 1024.
      RAISE EXCEPTION NEW zcx_port_error( `privileged port` ).
    ENDIF.
    rv_port = iv_port.
  ENDMETHOD.

  METHOD open_port.
    rv_port = check_privileged( parse_port( iv_raw ) ).
  ENDMETHOD.
ENDCLASS.
