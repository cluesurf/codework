defmodule CsvInterpolator do
  defmacro sigil_v({:<<>>, _metadata, parts}, []) do
    escaped_parts =
      Enum.map(parts, fn
        literal when is_binary(literal) ->
          literal

        {:"::", metadata, [expression, type]} ->
          {:"::", metadata, [quote(do: CsvInterpolator.escape(unquote(expression))), type]}
      end)

    {:<<>>, [], escaped_parts}
  end

  def escape(value) do
    text = to_string(value)
    if String.contains?(text, ","), do: ~s("#{text}"), else: text
  end
end

defmodule CustomInterpolators do
  import CsvInterpolator

  def format_row(city, postal_code) do
    ~v"#{city},#{postal_code}"
  end
end
