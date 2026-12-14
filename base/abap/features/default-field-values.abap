CLASS zcl_default_fields DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_server_options,
             host TYPE string,
             port TYPE i,
             tls  TYPE abap_bool,
           END OF ty_server_options.

    CLASS-METHODS create_options
      IMPORTING iv_port           TYPE i
      RETURNING VALUE(rs_options) TYPE ty_server_options.
ENDCLASS.

CLASS zcl_default_fields IMPLEMENTATION.
  METHOD create_options.
    DATA: BEGIN OF ls_defaults,
            host TYPE string    VALUE `localhost`,
            port TYPE i         VALUE 8080,
            tls  TYPE abap_bool VALUE abap_false,
          END OF ls_defaults.

    rs_options = VALUE ty_server_options( BASE ls_defaults port = iv_port ).
  ENDMETHOD.
ENDCLASS.
