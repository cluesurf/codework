Code.require_file("code.exs", __DIR__)

defmodule BinaryTreesHarness do
  def main do
    requested =
      case System.argv() do
        [first | _] -> parse_int(first, 14)
        [] -> 14
      end

    {stretch_depth, stretch_check, depth_rows, effective_max, long_check} =
      BinaryTrees.solve(requested)

    IO.puts("stretch tree of depth #{stretch_depth}\t check: #{stretch_check}")

    Enum.each(depth_rows, fn {iterations, depth, total} ->
      IO.puts("#{iterations}\t trees of depth #{depth}\t check: #{total}")
    end)

    IO.puts("long lived tree of depth #{effective_max}\t check: #{long_check}")
  end

  defp parse_int(text, default) do
    case Integer.parse(text) do
      {value, ""} -> value
      _ -> default
    end
  end
end

BinaryTreesHarness.main()
