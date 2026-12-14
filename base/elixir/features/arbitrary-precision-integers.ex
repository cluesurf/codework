defmodule ArbitraryPrecisionIntegers do
  def power_of_two do
    2 ** 100
  end

  def factorial(number) do
    Enum.reduce(1..number, 1, &*/2)
  end

  def examples do
    {power_of_two(), factorial(30)}
  end
end
