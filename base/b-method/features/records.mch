MACHINE Library
DEFINITIONS
  Book == struct(title : STRING, pages : NAT)
CONSTANTS sicp
PROPERTIES
  sicp : Book &
  sicp = rec(title : "SICP", pages : 657)
OPERATIONS
  t, p <-- bookFields =
  BEGIN
    t := sicp'title || p := sicp'pages
  END
END
