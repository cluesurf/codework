FUNCTION inspect_primes
  COMPILE_OPT idl2
  primes = [2L, 3L, 5L, 7L, 11L]
  RETURN, [N_ELEMENTS(primes), primes[0], primes[-1]]
END

PRINT, inspect_primes()
END
