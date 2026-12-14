defmodule FloatingPointNumbers do
  def circle_area(radius) do
    :math.pi() * radius * radius
  end

  def safe_divide(numerator, denominator) do
    try do
      {:ok, numerator / denominator}
    rescue
      ArithmeticError -> :non_finite_error
    end
  end

  def inspect_values do
    {circle_area(2.5), safe_divide(1.0, 0.0), safe_divide(0.0, 0.0)}
  end
end
