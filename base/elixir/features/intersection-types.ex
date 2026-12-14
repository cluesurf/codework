defmodule IntersectionTypes do
  @type named :: %{required(:name) => String.t(), optional(atom()) => term()}
  @type aged :: %{required(:age) => integer(), optional(atom()) => term()}
  @type person :: %{
          required(:name) => String.t(),
          required(:age) => integer(),
          optional(atom()) => term()
        }

  @spec badge(person()) :: String.t()
  def badge(%{name: name, age: age}) when is_binary(name) and is_integer(age) do
    "#{name} (#{age})"
  end
end
