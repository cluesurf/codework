REPORT z_test.

PARAMETERS: p_limit TYPE i DEFAULT 1000000,
            p_iter  TYPE i DEFAULT 1.

START-OF-SELECTION.
  DATA lv_iters TYPE i.
  DATA ls_res TYPE zcl_codework=>ty_sieve_result.
  DATA lv_out TYPE string.

  lv_iters = p_iter.
  IF lv_iters < 1.
    lv_iters = 1.
  ENDIF.

  DO lv_iters TIMES.
    ls_res = zcl_codework=>sieve_primes( p_limit ).
  ENDDO.

  lv_out = |{ ls_res-count } { ls_res-last_prime } { ls_res-sum }|.
  WRITE: / lv_out.
