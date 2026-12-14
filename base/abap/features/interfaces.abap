INTERFACE lif_greeter.
  METHODS greet
    IMPORTING iv_name        TYPE string
    RETURNING VALUE(rv_text) TYPE string.
ENDINTERFACE.

CLASS lcl_friendly_greeter DEFINITION FINAL.
  PUBLIC SECTION.
    INTERFACES lif_greeter.
ENDCLASS.

CLASS lcl_friendly_greeter IMPLEMENTATION.
  METHOD lif_greeter~greet.
    rv_text = |Hello, { iv_name }!|.
  ENDMETHOD.
ENDCLASS.

CLASS zcl_interface_demo DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS say_hello
      RETURNING VALUE(rv_text) TYPE string.
ENDCLASS.

CLASS zcl_interface_demo IMPLEMENTATION.
  METHOD say_hello.
    DATA(li_greeter) = CAST lif_greeter( NEW lcl_friendly_greeter( ) ).
    rv_text = li_greeter->greet( `Ada` ).
  ENDMETHOD.
ENDCLASS.
