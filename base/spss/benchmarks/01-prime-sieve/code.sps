DEFINE !prime_sieve (limit=!TOKENS(1))
MATRIX.
COMPUTE n_limit = !limit.
DO IF (n_limit < 2).
  COMPUTE summary = {0, 0, 0}.
ELSE.
  COMPUTE is_prime = MAKE(n_limit, 1, 1).
  COMPUTE is_prime(1) = 0.
  COMPUTE p = 2.
  DO IF (p * p <= n_limit).
    LOOP.
      DO IF (is_prime(p) = 1).
        COMPUTE m = p * p.
        LOOP.
          COMPUTE is_prime(m) = 0.
          COMPUTE m = m + p.
        END LOOP IF (m > n_limit).
      END IF.
      COMPUTE p = p + 1.
    END LOOP IF (p * p > n_limit).
  END IF.

  COMPUTE count_val = 0.
  COMPUTE last_prime = 0.
  COMPUTE total_sum = 0.
  LOOP k = 2 TO n_limit.
    DO IF (is_prime(k) = 1).
      COMPUTE count_val = count_val + 1.
      COMPUTE last_prime = k.
      COMPUTE total_sum = total_sum + k.
    END IF.
  END LOOP.
  COMPUTE summary = {count_val, last_prime, total_sum}.
END IF.
PRINT summary /FORMAT="F12.0" /CLABELS="count" "last_prime" "sum".
END MATRIX.
!ENDDEFINE.
