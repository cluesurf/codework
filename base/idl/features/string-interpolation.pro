FUNCTION format_status, name, unread_count
  COMPILE_OPT idl2
  RETURN, `Hello, ${name} (${unread_count} unread)`
END

PRINT, format_status('Ada', 3)
END
