defmodule FloorDivision do
  def examples do
    %{
      positive_floor: Integer.floor_div(7, 2),
      negative_floor: Integer.floor_div(-7, 2),
      negative_truncated: div(-7, 2),
      both_negative_floor: Integer.floor_div(-7, -2)
    }
  end
end
