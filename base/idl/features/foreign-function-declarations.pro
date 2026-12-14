FUNCTION c_abs, value
  COMPILE_OPT idl2
  ; Invoke external C wrapper around libc abs(int) via IDL's FFI primitive.
  lib = (!VERSION.OS_FAMILY EQ 'Windows') ? 'c_abs.dll' : './libc_abs.so'
  RETURN, CALL_EXTERNAL(lib, 'c_abs_wrapper', LONG(value), $
                        /CDECL, /I_VALUE)
END

PRINT, c_abs(-42L)
PRINT, c_abs(17L)
END
