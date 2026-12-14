DEFINE TABLE book SCHEMAFULL;
DEFINE FIELD title ON book TYPE string READONLY;
DEFINE FIELD pages ON book TYPE int READONLY;

CREATE book:sicp SET title = "SICP", pages = 657;

SELECT VALUE string::concat(title, " (", pages, " pages)")
FROM ONLY book:sicp;
