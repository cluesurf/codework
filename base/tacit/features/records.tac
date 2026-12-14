unit Library {
  export public type Book = { title : Text, pages : Int };

  export public summarize : Book -> Text =
    lambda book.
      @concat book.title (@concat " (" (@concat (@int_to_text book.pages) " pages)"));

  export public sicp : Book = { title = "SICP", pages = 657 };
  export public summary : Text = summarize sicp;
}
