defmodule BlankDiscardIdentifier do
  def second_value({_, second}) do
    second
  end

  def examples do
    {second_value({10, 42}), second_value({"skip", "keep"})}
  end
end
