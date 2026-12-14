defmodule ConditionalStatements do
  def record_sign(number, log \\ []) do
    cond do
      number > 0 -> log ++ ["pos"]
      number == 0 -> log ++ ["zero"]
      true -> log ++ ["neg"]
    end
  end

  def examples do
    {record_sign(4), record_sign(0), record_sign(-9)}
  end
end
