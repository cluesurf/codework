" Run SAP ABAP Test Cockpit (ATC), Extended Program Check (SLIN), or abaplint on this class.
CLASS zcl_linter_demo DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS inspect_flag
      IMPORTING iv_flag          TYPE abap_bool
      RETURNING VALUE(rv_status) TYPE string.
ENDCLASS.

CLASS zcl_linter_demo IMPLEMENTATION.
  METHOD inspect_flag.
    DATA lv_temp TYPE i VALUE 5. " ATC/SLIN warning: local variable lv_temp is never used
    IF xsdbool( iv_flag = abap_true ) = abap_true. " ATC/abaplint warning: redundant boolean comparison
      rv_status = `enabled`.
    ELSE.
      rv_status = `disabled`.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
