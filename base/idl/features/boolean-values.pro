COMPILE_OPT idl3

is_ready = BOOLEAN(1)
has_error = BOOLEAN(0)

PRINT, is_ready && ~has_error
PRINT, ~is_ready || has_error
PRINT, BOOLEAN(0) || (3 GT 5)
PRINT, TYPENAME(is_ready) EQ 'BOOLEAN'
END
