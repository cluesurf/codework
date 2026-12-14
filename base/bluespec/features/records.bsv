typedef struct {
    String title;
    Integer pages;
} Book deriving (Eq);

Book sicp = Book { title: "SICP", pages: 657 };
String summary = sicp.title + " (" + integerToString(sicp.pages) + " pages)";
