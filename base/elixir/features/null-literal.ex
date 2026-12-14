defmodule NullLiteral do
  def display_name(nil), do: "guest"
  def display_name(nickname), do: nickname

  def examples do
    nickname = nil
    {display_name(nickname), display_name("Ada")}
  end
end
