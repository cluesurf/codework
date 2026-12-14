FUNCTION format_book, record
  COMPILE_OPT idl2
  RETURN, `${record.title} (${record.pages} pages)`
END

sicp = { Book, title: 'SICP', pages: 657L }
PRINT, format_book(sicp)
END
