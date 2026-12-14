# Run inline ExUnit suites with `mix test`.
defmodule Arithmetic do
  def add(left, right), do: left + right
end

defmodule ArithmeticTest do
  use ExUnit.Case, async: true

  test "adds integers" do
    assert Arithmetic.add(2, 3) == 5
  end
end
