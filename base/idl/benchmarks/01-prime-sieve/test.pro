PRO test_prime_sieve
  COMPILE_OPT idl2
  small = prime_sieve_summary(10ULL)
  IF (small[0] NE 4ULL) OR (small[1] NE 7ULL) OR (small[2] NE 17ULL) THEN BEGIN
    PRINT, 'FAIL N=10 mismatch'
    EXIT, STATUS=1
  ENDIF
  PRINT, STRTRIM(small[0], 2), ' ', STRTRIM(small[1], 2), ' ', STRTRIM(small[2], 2)

  medium = prime_sieve_summary(10000ULL)
  IF (medium[0] NE 1229ULL) OR (medium[1] NE 9973ULL) OR (medium[2] NE 5736396ULL) THEN BEGIN
    PRINT, 'FAIL N=10000 mismatch'
    EXIT, STATUS=1
  ENDIF
  PRINT, STRTRIM(medium[0], 2), ' ', STRTRIM(medium[1], 2), ' ', STRTRIM(medium[2], 2)
END

test_prime_sieve
