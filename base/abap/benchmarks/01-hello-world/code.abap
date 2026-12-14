CLASS zcl_codework DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS hello_world
      RETURNING VALUE(rv_message) TYPE string.
ENDCLASS.

CLASS zcl_codework IMPLEMENTATION.
  METHOD hello_world.
    rv_message = `Hello, world!`.
  ENDMETHOD.
ENDCLASS.
