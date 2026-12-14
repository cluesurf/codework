defmodule WordFrequency do
  def count(bytes, top_n) do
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

    {Enum.take(sorted, top_n), total, map_size(counts)}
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
