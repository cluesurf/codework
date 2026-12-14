CLASS zcl_output_parameters DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS try_parse_port
      IMPORTING iv_text TYPE string
      EXPORTING ev_port TYPE i
                ev_ok   TYPE abap_bool.

    CLASS-METHODS run_demo
      RETURNING VALUE(rv_verified) TYPE abap_bool.
ENDCLASS.

CLASS zcl_output_parameters IMPLEMENTATION.
  METHOD try_parse_port.
    TRY.
        ev_port = CONV i( iv_text ).
        ev_ok = abap_true.
      CATCH cx_sy_conversion_no_number.
        ev_port = 0.
        ev_ok = abap_false.
    ENDTRY.
  ENDMETHOD.

  METHOD run_demo.
    try_parse_port( EXPORTING iv_text = `8080`
                    IMPORTING ev_port = DATA(lv_p1) ev_ok = DATA(lv_ok1) ).
    try_parse_port( EXPORTING iv_text = `abc`
                    IMPORTING ev_port = DATA(lv_p2) ev_ok = DATA(lv_ok2) ).
    rv_verified = xsdbool( lv_ok1 = abap_true AND lv_p1 = 8080
                       AND lv_ok2 = abap_false AND lv_p2 = 0 ).
  ENDMETHOD.
ENDCLASS.
