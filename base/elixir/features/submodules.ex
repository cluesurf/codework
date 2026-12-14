defmodule Math do
  def square(value), do: value * value

  defmodule Test do
    def run do
      25 = Math.square(5)
      :ok
    end
  end
end
