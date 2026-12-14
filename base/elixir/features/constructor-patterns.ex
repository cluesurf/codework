defmodule Circle do
  defstruct [:radius]
end

defmodule Rect do
  defstruct [:width, :height]
end

defmodule ConstructorPatterns do
  def area(%Circle{radius: radius}), do: Float.round(:math.pi() * radius * radius, 3)
  def area(%Rect{width: width, height: height}), do: width * height

  def examples do
    {area(%Rect{width: 3, height: 4}), area(%Circle{radius: 2})}
  end
end
