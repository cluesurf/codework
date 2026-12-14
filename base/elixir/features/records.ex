defmodule Book do
  defstruct [:title, :pages]

  def summary(%Book{title: title, pages: pages}) do
    "#{title} (#{pages} pages)"
  end

  def example do
    book = %Book{title: "SICP", pages: 657}
    summary(book)
  end
end
