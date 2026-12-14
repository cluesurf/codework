FUNCTION format_summary, entry
  COMPILE_OPT idl2
  RETURN, `${entry.name}: ${entry.score}`
END

entry = { name: 'Ada', score: 95L }
PRINT, format_summary(entry)
END
