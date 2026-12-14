defmodule PinOperator do
  def match_pinned(expected, pair) do
    case pair do
      {^expected, value} -> value
      _ -> "mismatch"
    end
  end

  def examples do
    {match_pinned(42, {42, "ok"}), match_pinned(42, {99, "no"})}
  end
end
