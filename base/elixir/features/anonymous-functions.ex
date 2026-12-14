defmodule AnonymousFunctions do
  def make_adder(step), do: fn value -> value + step end

  def result do
    add_five = make_adder(5)
    add_five.(7)
  end
end
