" Profile with SAP ABAP Runtime Analysis (transaction SAT / ADT ABAP Profiling).
CLASS zcl_profiler_demo DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS fib
      IMPORTING iv_n             TYPE i
      RETURNING VALUE(rv_value)  TYPE i.

    CLASS-METHODS run_profiled
      RETURNING VALUE(rv_value)  TYPE i.
ENDCLASS.

CLASS zcl_profiler_demo IMPLEMENTATION.
  METHOD fib.
    IF iv_n <= 1.
      rv_value = iv_n.
      RETURN.
    ENDIF.
    rv_value = fib( iv_n - 1 ) + fib( iv_n - 2 ).
  ENDMETHOD.

  METHOD run_profiled.
    SET RUN TIME ANALYZER ON.
    rv_value = fib( 30 ).
    SET RUN TIME ANALYZER OFF.
  ENDMETHOD.
ENDCLASS.
