CLASS zcl_named_arguments DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS connect
      IMPORTING iv_host          TYPE string
                iv_port          TYPE i
                iv_tls           TYPE abap_bool
      RETURNING VALUE(rv_url)    TYPE string.

    CLASS-METHODS example_url
      RETURNING VALUE(rv_url)    TYPE string.
ENDCLASS.

CLASS zcl_named_arguments IMPLEMENTATION.
  METHOD connect.
    DATA(lv_scheme) = COND string( WHEN iv_tls = abap_true THEN `https` ELSE `http` ).
    rv_url = |{ lv_scheme }://{ iv_host }:{ iv_port }|.
  ENDMETHOD.

  METHOD example_url.
    rv_url = connect( iv_tls  = abap_true
                      iv_port = 443
                      iv_host = `example.com` ).
  ENDMETHOD.
ENDCLASS.
