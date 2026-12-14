defmodule SwapMacro do
  defmacro swap(left, right) do
    quote do
      temp = unquote(left)
      {unquote(right), temp}
    end
  end
end

defmodule HygienicMacros do
  require SwapMacro

  def demo do
    temp = "first"
    other = "second"
    {swapped_first, swapped_second} = SwapMacro.swap(temp, other)
    {swapped_first, swapped_second, temp}
  end
end
