defmodule ExpressionBlocks do
  def compute_area do
    area =
      (fn ->
         width = 6
         height = 7
         width * height
       end).()

    area
  end
end
