type s_book from structure
    string title
    long pages
end type

public function string of_summarize_book ();
s_book lstr_book
lstr_book.title = "SICP"
lstr_book.pages = 657
RETURN lstr_book.title + " (" + String(lstr_book.pages) + " pages)"
end function
