defmodule ExceptionHandlingExpressions do
  def parse_or_default(text, fallback) do
    try do
      String.to_integer(text)
    rescue
      ArgumentError -> fallback
    end
  end

  def examples do
    {parse_or_default("42", 0), parse_or_default("bad", 0)}
  end
end
