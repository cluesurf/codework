# ElixirLS and Expert provide hover types and go-to-definition over LSP.
defmodule LanguageServerDemo do
  @doc "Greets a person by name."
  @spec greet(String.t()) :: String.t()
  def greet(name) do
    "Hello, #{name}!"
  end
end
