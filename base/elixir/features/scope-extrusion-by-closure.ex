defmodule ScopeExtrusionByClosure do
  def make_adder(offset) do
    fn value -> value + offset end
  end

  def demo do
    add_seven = make_adder(7)
    add_ten = make_adder(10)
    {add_seven.(5), add_ten.(5)}
  end
end
