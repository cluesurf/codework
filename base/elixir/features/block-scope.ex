defmodule BlockScope do
  def demo(inner_override \\ 25) do
    total = 10

    inner_total =
      case inner_override do
        value ->
          total = value
          total
      end

    {inner_total, total}
  end
end
