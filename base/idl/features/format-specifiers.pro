FUNCTION format_row, label, value
  COMPILE_OPT idl2
  row = `${label, "%-6s"}=${value, "%.2f"}`
  RETURN, row
END

PRINT, format_row('pi', 3.14159D)
PRINT, format_row('e', 2.71828D)
END
