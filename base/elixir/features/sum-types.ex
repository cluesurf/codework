defmodule SumTypes do
  @type shape :: {:circle, float()} | {:rectangle, float(), float()}

  @spec area(shape()) :: float()
  def area({:circle, radius}), do: :math.pi() * radius * radius
  def area({:rectangle, width, height}), do: width * height

  def examples do
    {Float.round(area({:circle, 2.0}), 5), area({:rectangle, 3.0, 4.0})}
  end
end
