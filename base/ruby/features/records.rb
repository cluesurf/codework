Book = Data.define(:title, :pages) do
  def summary
    "#{title} (#{pages} pages)"
  end
end

book = Book.new(title: "SICP", pages: 657)
puts book.summary
