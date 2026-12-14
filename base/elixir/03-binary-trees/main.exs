defmodule BinaryTrees do
  def main do
    requested =
      case System.argv() do
        [first | _] -> parse_int(first, 14)
        [] -> 14
      end

    min_depth = 4
    effective_max = max(min_depth + 2, requested)
    stretch_depth = effective_max + 1

    stretch_check = check_tree(make_tree(stretch_depth))
    IO.puts("stretch tree of depth #{stretch_depth}\t check: #{stretch_check}")

    long_lived_tree = make_tree(effective_max)
    run_depths(min_depth, effective_max, min_depth)

    long_check = check_tree(long_lived_tree)
    IO.puts("long lived tree of depth #{effective_max}\t check: #{long_check}")
  end

  defp parse_int(text, default) do
    case Integer.parse(text) do
      {value, ""} -> value
      _ -> default
    end
  end

  defp make_tree(depth) when depth <= 0, do: :leaf

  defp make_tree(depth) do
    {make_tree(depth - 1), make_tree(depth - 1)}
  end

  defp check_tree(:leaf), do: 1

  defp check_tree({left, right}) do
    1 + check_tree(left) + check_tree(right)
  end

  defp sum_iterations(_depth, remaining, acc) when remaining <= 0, do: acc

  defp sum_iterations(depth, remaining, acc) do
    sum_iterations(depth, remaining - 1, acc + check_tree(make_tree(depth)))
  end

  defp run_depths(depth, max_depth, _min_depth) when depth > max_depth, do: :ok

  defp run_depths(depth, max_depth, min_depth) do
    iterations = Bitwise.bsl(1, max_depth - depth + min_depth)
    total = sum_iterations(depth, iterations, 0)
    IO.puts("#{iterations}\t trees of depth #{depth}\t check: #{total}")
    run_depths(depth + 2, max_depth, min_depth)
  end
end

BinaryTrees.main()
