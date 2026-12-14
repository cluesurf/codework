defmodule DerivedUser do
  @derive Inspect
  defstruct [:name]
end

defmodule DeriveMacros do
  def demo do
    first = %DerivedUser{name: "Ada"}
    second = %DerivedUser{name: "Ada"}
    {first == second, inspect(first)}
  end
end
