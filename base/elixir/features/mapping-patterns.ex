defmodule MappingPatterns do
  def handle(%{"type" => "click", "x" => x}), do: x
  def handle(_event), do: -1

  def examples do
    {
      handle(%{"type" => "click", "x" => 42, "y" => 9}),
      handle(%{"type" => "hover", "x" => 10})
    }
  end
end
