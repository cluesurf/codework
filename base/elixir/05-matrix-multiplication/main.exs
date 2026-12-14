defmodule MatrixMultiplication do
  def main do
    case System.argv() do
      [file_path | _] ->
        case File.read(file_path) do
          {:ok, bytes} ->
            tokens = :binary.split(bytes, [" ", "\t", "\n", "\r", "\v", "\f"], [:global, :trim_all])

            case parse_matrices(tokens) do
              {:ok, size, left, right} ->
                mid = div(size, 2)
                {trace, sum, c00, cmid, clast} =
                  multiply_cells(left, right, size, mid, 0, 0, 0.0, 0.0, 0.0, 0.0, 0.0)

                IO.puts("size #{size}")
                IO.puts("trace #{format_fixed6(trace)}")
                IO.puts("sum #{format_fixed6(sum)}")
                IO.puts("corners #{format_fixed6(c00)} #{format_fixed6(cmid)} #{format_fixed6(clast)}")

              :error ->
                IO.puts(:stderr, "Malformed matrix file: #{file_path}")
                System.halt(1)
            end

          {:error, _reason} ->
            IO.puts(:stderr, "Failed to read file: #{file_path}")
            System.halt(1)
        end

      [] ->
        IO.puts(:stderr, "Usage: main.exs <input_file>")
        System.halt(1)
    end
  end

  defp parse_matrices([size_tok | rest]) do
    case Integer.parse(size_tok) do
      {size, ""} when size > 0 ->
        count = size * size

        with {:ok, left_vals, after_left} <- take_floats(rest, count, []),
             {:ok, right_vals, _remaining} <- take_floats(after_left, count, []) do
          {:ok, size, List.to_tuple(left_vals), List.to_tuple(right_vals)}
        end

      _ ->
        :error
    end
  end

  defp parse_matrices([]), do: :error

  defp parse_number(token) do
    normalized =
      cond do
        String.starts_with?(token, ".") -> "0" <> token
        String.starts_with?(token, "-.") -> "-0." <> String.slice(token, 2..-1//1)
        String.starts_with?(token, "+.") -> "0." <> String.slice(token, 2..-1//1)
        true -> token
      end

    case Float.parse(normalized) do
      {value, ""} -> {:ok, value}
      _ -> :error
    end
  end

  defp take_floats(tokens, remaining, acc) when remaining <= 0 do
    {:ok, :lists.reverse(acc), tokens}
  end

  defp take_floats([head | tail], remaining, acc) do
    case parse_number(head) do
      {:ok, value} -> take_floats(tail, remaining - 1, [value | acc])
      :error -> :error
    end
  end

  defp take_floats([], _remaining, _acc), do: :error

  defp dot_product(_left, _right, size, _row_base, _col, k, acc) when k >= size do
    acc
  end

  defp dot_product(left, right, size, row_base, col, k, acc) do
    a = elem(left, row_base + k)
    b = elem(right, k * size + col)
    dot_product(left, right, size, row_base, col, k + 1, acc + a * b)
  end

  defp multiply_cells(_left, _right, size, _mid, row, _col, trace, sum, c00, cmid, clast)
       when row >= size do
    {trace, sum, c00, cmid, clast}
  end

  defp multiply_cells(left, right, size, mid, row, col, trace, sum, c00, cmid, clast)
       when col >= size do
    multiply_cells(left, right, size, mid, row + 1, 0, trace, sum, c00, cmid, clast)
  end

  defp multiply_cells(left, right, size, mid, row, col, trace, sum, c00, cmid, clast) do
    value = dot_product(left, right, size, row * size, col, 0, 0.0)
    next_trace = if row == col, do: trace + value, else: trace
    next_c00 = if row == 0 and col == 0, do: value, else: c00
    next_cmid = if row == mid and col == mid, do: value, else: cmid
    next_clast = if row == size - 1 and col == size - 1, do: value, else: clast

    multiply_cells(
      left,
      right,
      size,
      mid,
      row,
      col + 1,
      next_trace,
      sum + value,
      next_c00,
      next_cmid,
      next_clast
    )
  end

  defp format_fixed6(value) do
    normalized = if abs(value) < 1.0e-12, do: 0.0, else: value
    formatted = :erlang.float_to_binary(normalized, decimals: 6)
    if formatted == "-0.000000", do: "0.000000", else: formatted
  end
end

MatrixMultiplication.main()
