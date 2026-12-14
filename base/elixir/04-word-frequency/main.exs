defmodule WordFrequency do
  def main do
    case System.argv() do
      [file_path | rest] ->
        top_n =
          case rest do
            [raw_top | _] -> max(0, parse_int(raw_top, 10))
            [] -> 10
          end

        case File.read(file_path) do
          {:ok, bytes} ->
            {counts, total} = scan_bytes(bytes, [], %{}, 0)

            sorted =
              counts
              |> Enum.sort(fn {w1, c1}, {w2, c2} ->
                if c1 != c2 do
                  c1 > c2
                else
                  w1 <= w2
                end
              end)

            sorted
            |> Enum.take(top_n)
            |> Enum.each(fn {word, count} ->
              IO.puts("#{word} #{count}")
            end)

            IO.puts("total #{total} unique #{map_size(counts)}")

          {:error, _reason} ->
            IO.puts(:stderr, "Failed to read file: #{file_path}")
            System.halt(1)
        end

      [] ->
        IO.puts(:stderr, "Usage: main.exs <input_file> [top_n]")
        System.halt(1)
    end
  end

  defp parse_int(text, default) do
    case Integer.parse(text) do
      {value, ""} -> value
      _ -> default
    end
  end

  defp scan_bytes(<<byte, rest::binary>>, current, counts, total)
       when byte >= ?A and byte <= ?Z do
    scan_bytes(rest, [byte + 32 | current], counts, total)
  end

  defp scan_bytes(<<byte, rest::binary>>, current, counts, total)
       when byte >= ?a and byte <= ?z do
    scan_bytes(rest, [byte | current], counts, total)
  end

  defp scan_bytes(<<_byte, rest::binary>>, [], counts, total) do
    scan_bytes(rest, [], counts, total)
  end

  defp scan_bytes(<<_byte, rest::binary>>, current, counts, total) do
    word = current |> :lists.reverse() |> :erlang.list_to_binary()
    next_counts = Map.update(counts, word, 1, &(&1 + 1))
    scan_bytes(rest, [], next_counts, total + 1)
  end

  defp scan_bytes(<<>>, [], counts, total) do
    {counts, total}
  end

  defp scan_bytes(<<>>, current, counts, total) do
    word = current |> :lists.reverse() |> :erlang.list_to_binary()
    next_counts = Map.update(counts, word, 1, &(&1 + 1))
    {next_counts, total + 1}
  end
end

WordFrequency.main()
