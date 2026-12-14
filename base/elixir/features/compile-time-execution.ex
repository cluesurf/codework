defmodule CompileTimeExecution do
  @fact_6 Enum.reduce(1..6, 1, &*/2)

  def fact_6 do
    @fact_6
  end
end
