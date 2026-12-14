defmodule Shadowing do
  def compute do
    value = "42"
    value = String.to_integer(value)
    value = value * 2
    value
  end
end
