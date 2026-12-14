CLASS zcl_short_circuit DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    DATA mv_probe_count TYPE i READ-ONLY.

    METHODS safe_divides
      IMPORTING iv_divisor       TYPE i
                iv_dividend      TYPE i
      RETURNING VALUE(rv_result) TYPE abap_bool.

    METHODS probe_side_effect
      RETURNING VALUE(rv_result) TYPE abap_bool.

    METHODS run_demo
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_short_circuit IMPLEMENTATION.
  METHOD safe_divides.
    rv_result = xsdbool( iv_divisor <> 0 AND iv_dividend MOD iv_divisor = 0 ).
  ENDMETHOD.

  METHOD probe_side_effect.
    mv_probe_count += 1.
    rv_result = abap_true.
  ENDMETHOD.

  METHOD run_demo.
    DATA(lv_zero_safe) = safe_divides( iv_divisor = 0 iv_dividend = 10 ).
    DATA(lv_or_short) = xsdbool( abap_true = abap_true OR probe_side_effect( ) = abap_true ).
    rv_ok = xsdbool( lv_zero_safe = abap_false AND lv_or_short = abap_true AND mv_probe_count = 0 ).
  ENDMETHOD.
ENDCLASS.
