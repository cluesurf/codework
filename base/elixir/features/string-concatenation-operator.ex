defmodule StringConcatenationOperator do
  def full_name(first, last) do
    first <> " " <> last
  end

  def examples do
    {full_name("Ada", "Lovelace"), "v" <> "2"}
  end
end
