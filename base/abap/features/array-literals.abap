CLASS zcl_array_literals DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_summary,
             length TYPE i,
             first  TYPE i,
             last   TYPE i,
           END OF ty_summary.

    CLASS-METHODS inspect_primes
      RETURNING VALUE(rs_summary) TYPE ty_summary.
ENDCLASS.

CLASS zcl_array_literals IMPLEMENTATION.
  METHOD inspect_primes.
    DATA(lt_primes) = VALUE int4_table( ( 2 ) ( 3 ) ( 5 ) ( 7 ) ( 11 ) ).
    rs_summary = VALUE ty_summary(
      length = lines( lt_primes )
      first  = lt_primes[ 1 ]
      last   = lt_primes[ lines( lt_primes ) ] ).
  ENDMETHOD.
ENDCLASS.
