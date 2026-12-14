CLASS zcl_codework DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_sieve_result,
             count      TYPE int8,
             last_prime TYPE int8,
             sum        TYPE int8,
           END OF ty_sieve_result.

    CLASS-METHODS sieve_primes
      IMPORTING iv_limit         TYPE i
      RETURNING VALUE(rs_result) TYPE ty_sieve_result.
ENDCLASS.

CLASS zcl_codework IMPLEMENTATION.
  METHOD sieve_primes.
    DATA lt_is_prime TYPE STANDARD TABLE OF i WITH EMPTY KEY.
    DATA lv_p TYPE int8.
    DATA lv_m TYPE int8.
    DATA lv_n TYPE i.
    DATA lv_limit8 TYPE int8.

    CLEAR rs_result.
    IF iv_limit < 2.
      RETURN.
    ENDIF.

    DO iv_limit + 1 TIMES.
      APPEND 1 TO lt_is_prime.
    ENDDO.
    lt_is_prime[ 1 ] = 0.
    lt_is_prime[ 2 ] = 0.

    lv_limit8 = iv_limit.
    lv_p = 2.
    WHILE lv_p * lv_p <= lv_limit8.
      IF lt_is_prime[ lv_p + 1 ] <> 0.
        lv_m = lv_p * lv_p.
        WHILE lv_m <= lv_limit8.
          lt_is_prime[ lv_m + 1 ] = 0.
          lv_m = lv_m + lv_p.
        ENDWHILE.
      ENDIF.
      lv_p = lv_p + 1.
    ENDWHILE.

    lv_n = 2.
    WHILE lv_n <= iv_limit.
      IF lt_is_prime[ lv_n + 1 ] <> 0.
        rs_result-count = rs_result-count + 1.
        rs_result-last_prime = lv_n.
        rs_result-sum = rs_result-sum + lv_n.
      ENDIF.
      lv_n = lv_n + 1.
    ENDWHILE.
  ENDMETHOD.
ENDCLASS.
