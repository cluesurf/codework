CLASS zcl_case_folding DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS run_counter
      RETURNING VALUE(rv_result) TYPE i.
ENDCLASS.

CLASS zcl_case_folding IMPLEMENTATION.
  METHOD run_counter.
    DATA TotalCount TYPE i VALUE 0.
    totalcount = totalcount + 1.
    totalcount = totalcount + 1.
    rv_result = TOTALCOUNT.
  ENDMETHOD.
ENDCLASS.
