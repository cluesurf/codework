defmodule BinaryTrees do
  def solve(requested) do
    min_depth = 4
    effective_max = max(min_depth + 2, requested)
    stretch_depth = effective_max + 1

    stretch_check = check_tree(make_tree(stretch_depth))
    long_lived_tree = make_tree(effective_max)
    depth_rows = collect_depths(min_depth, effective_max, min_depth, [])
    long_check = check_tree(long_lived_tree)

    {stretch_depth, stretch_check, depth_rows, effective_max, long_check}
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

  defp collect_depths(depth, max_depth, _min_depth, acc) when depth > max_depth do
    :lists.reverse(acc)
  end

  defp collect_depths(depth, max_depth, min_depth, acc) do
    iterations = Bitwise.bsl(1, max_depth - depth + min_depth)
    total = sum_iterations(depth, iterations, 0)
    collect_depths(depth + 2, max_depth, min_depth, [{iterations, depth, total} | acc])
  end
end
