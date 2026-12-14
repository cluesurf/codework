defmodule Assertions do
  import ExUnit.Assertions

  def positive_ratio(numerator, denominator) do
    assert denominator > 0, "denominator must be positive"
    div(numerator, denominator)
  end
end
