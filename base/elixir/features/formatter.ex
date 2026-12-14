# Run `mix format` to format project files into canonical Elixir style.
defmodule FormatterDemo do
  def format_snippet do
    unformatted = "defmodule Demo do\n  def greet( name ) do\n\"Hello, \#{name}!\"\nend\nend\n"
    IO.iodata_to_binary(Code.format_string!(unformatted))
  end
end
