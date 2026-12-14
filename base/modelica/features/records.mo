package Library
  record Book
    String title;
    Integer pages;
  end Book;

  constant Book sicp = Book(title = "SICP", pages = 657);
  constant String summary = sicp.title + " (" + String(sicp.pages) + " pages)";
end Library;
