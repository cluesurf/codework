defmodule MathInternal do
  def clamp(value, low, high) do
    value |> max(low) |> min(high)
  end
end

defmodule Prelude do
  defdelegate clamp(value, low, high), to: MathInternal
end

defmodule Reexports do
  import Prelude, only: [clamp: 3]

  def main do
    {clamp(15, 0, 10), clamp(-2, 0, 10)}
  end
end
