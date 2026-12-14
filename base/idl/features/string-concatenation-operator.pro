FUNCTION join_name, first, last
  COMPILE_OPT idl2
  full_name = first + ' ' + last
  RETURN, full_name
END

PRINT, join_name('Ada', 'Lovelace')
PRINT, 'v' + '2'
END
