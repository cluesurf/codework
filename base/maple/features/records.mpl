# Maple Record constructs structured values with named fields accessed via :-.
book := Record('title' = "SICP", 'pages' = 657):

SummarizeBook := proc(entry::record(title, pages))
    return sprintf("%s (%d pages)", entry:-title, entry:-pages);
end proc:

print(SummarizeBook(book)); # "SICP (657 pages)"
