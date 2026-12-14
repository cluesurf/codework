CLASS zcl_zero_init DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_metrics,
             count  TYPE i,
             ratio  TYPE f,
             active TYPE abap_bool,
             label  TYPE string,
           END OF ty_metrics.

    CLASS-METHODS default_metrics
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_zero_init IMPLEMENTATION.
  METHOD default_metrics.
    DATA ls_metrics TYPE ty_metrics.
    rv_ok = xsdbool( ls_metrics-count  = 0
                 AND ls_metrics-ratio  = 0
                 AND ls_metrics-active = abap_false
                 AND ls_metrics-label  = `` ).
  ENDMETHOD.
ENDCLASS.
