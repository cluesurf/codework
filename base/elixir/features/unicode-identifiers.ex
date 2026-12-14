defmodule UnicodeIdentifiers do
  def circle_area(radius) do
    π = 3.14159
    δ = radius * radius
    π * δ
  end

  def examples do
    {circle_area(2), circle_area(1)}
  end
end
