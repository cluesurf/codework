defmodule Greeter do
  @callback greet(String.t()) :: String.t()
end

defmodule FriendlyGreeter do
  @behaviour Greeter

  @impl Greeter
  def greet(name), do: "Hello, #{name}!"
end

defmodule Interfaces do
  def welcome(greeter, name) do
    greeter.greet(name)
  end
end
