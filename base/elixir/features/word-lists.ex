defmodule WordLists do
  def seasons do
    ~w(spring summer autumn winter)
  end

  def inspect_seasons do
    list = seasons()
    {list, length(list)}
  end
end
