struct Book
    title::String
    pages::Int
end

summarize(book::Book)::String = "$(book.title) ($(book.pages) pages)"

sicp = Book("SICP", 657)
println(summarize(sicp))
