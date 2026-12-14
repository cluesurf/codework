book := Immutable(rec(title := "SICP", pages := 657));
summary := Concatenation(book.title, " (", String(book.pages), " pages)");
Print(summary, "\n");
