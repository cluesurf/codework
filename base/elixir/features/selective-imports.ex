defmodule Stats do
  def min(left, right), do: if(left <= right, do: left, else: right)
  def max(left, right), do: if(left >= right, do: left, else: right)
  def abs(number), do: if(number < 0, do: -number, else: number)
end

defmodule SelectiveImports do
  import Kernel, except: [min: 2, max: 2, abs: 1]
  import Stats, only: [min: 2, max: 2]

  def bounds do
    {min(3, 7), max(3, 7)}
  end
end
