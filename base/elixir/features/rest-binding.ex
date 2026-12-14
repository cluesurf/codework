defmodule RestBinding do
  def split([head | tail]) do
    {head, tail}
  end

  def examples do
    {split([10, 20, 30, 40]), split([7])}
  end
end
