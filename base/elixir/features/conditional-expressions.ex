defmodule ConditionalExpressions do
  def classify(temperature) do
    tier =
      cond do
        temperature >= 30 -> "hot"
        temperature >= 15 -> "mild"
        true -> "cold"
      end

    tier
  end

  def examples do
    {classify(32), classify(20), classify(5)}
  end
end
